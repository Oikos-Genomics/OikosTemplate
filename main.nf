#!/usr/bin/env nextflow

nextflow.enable.dsl = 2

/*
 * Keiler Collier
 * OikosMap V1 - used to map and variant-call shortreads.
 *
 * Started: 12 Sep 2025
 * Last update: 12 Sep 2025
 * Pipeline input params supplied from nextflow.config
 */

// import modules
include { PRINT_HELP } from './modules/print_help'
include { PRINT_GREETING } from './modules/print_greeting'

workflow {
    //Main workflow verifies inputs to ensure quality
    main:
    // INTRODUCTORY BEHAVIOR
    if (params.help) {
        PRINT_HELP()
        exit 10
    }

    log.info """\
    O I K O S M A P - N F   P I P E L I N E
    ===================================
    Project directory           : $projectDir
    Directory of readfiles      : ${params.message}
    """
    .stripIndent()

    PRINT_GREETING(params.message)

    publish:
    greeting = PRINT_GREETING.out.greeting
}

output {
    greeting {}
}

