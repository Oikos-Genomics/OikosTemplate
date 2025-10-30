def PRINT_HELP() {
def message='''
    Basic Usage:
    nextflow run main.nf --message "Hello World!"
    
    Options:
        --help          Optional. Show this help message and exit
    '''
    log.info message.stripIndent()
}