include { DO_VCF_CALL_MASS } from './do_vcf_call_mass'
include { DO_VCF_CALL_IND } from './do_vcf_call_ind'

workflow CALL_VARIANTS {
    take:
    map_ch_ind
    map_ch_mass
    refseq
    prefix
    call_individual_vcfs

    main:

    def vcf_ch 
    if ( call_individual_vcfs ) {
        vcf_ch = DO_VCF_CALL_IND(map_ch_ind.combine(refseq))
    } else { 
        vcf_ch = DO_VCF_CALL_MASS(map_ch_mass.collect(), refseq, prefix) 
        }

    emit:
    vcf = vcf_ch
}