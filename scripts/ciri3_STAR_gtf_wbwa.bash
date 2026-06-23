#!/bin/bash
INDIR=$1
echo "INDIR=$INDIR"
OUTDIR=$2
echo "OUTDIR=$OUTDIR"
SM=${INDIR##*/}
echo "SM=$SM"
INCRAM=$(find $INDIR -name "${SM}_Unified*am")
echo "INCRAM=$INCRAM"
INJUNC=$(find $INDIR -name "${SM}_Unified*junction")
echo "INJUNC=$INJUNC"

samtools view -@ 4 -T $REF_FASTA -F 4 $INCRAM > /tmp/${SM}.mapped.sam
samtools view -@ 4 -T $REF_FASTA -f 4 $INCRAM > /tmp/${SM}.unmapped.sam

echo "finished samtools"

samtools collate -u -O /tmp/${SM}.unmapped.sam | \
samtools fastq -1 /tmp/${SM}_1.fastq.gz -2 /tmp/${SM}_2.fastq.gz -0 /dev/null

bwa-mem2 mem -T 19 -t 4 -o /tmp/${SM}.bwa.sam $REF_FASTA /tmp/${SM}_1.fastq.gz /tmp/${SM}_2.fastq.gz

java -jar /CIRI3/CIRI3_Java_18.0.1.jar -I ${INJUNC},/tmp/${SM}.mapped.sam,/tmp/${SM}.bwa.sam -O ${OUTDIR}/${SM}.ciri3 -F ${REF_FASTA} -A ${REF_GTF} -Ma 1