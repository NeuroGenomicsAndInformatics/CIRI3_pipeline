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

samtools view -@ 4 -T $REF_FASTA $INCRAM > /tmp/${SM}.mapped.sam
samtools head /tmp/${SM}.mapped.sam > /tmp/${SM}.bwa.sam
echo "finished samtools"

java -jar /CIRI3/CIRI3_Java_18.0.1.jar -I ${INJUNC},/tmp/${SM}.mapped.sam,/tmp/${SM}.bwa.sam -O ${OUTDIR}/${SM}.ciri3 -F ${REF_FASTA} -A ${REF_GTF} -Ma 1