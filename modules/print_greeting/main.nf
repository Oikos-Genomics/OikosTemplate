process PRINT_GREETING {
    tag "Saying hello with ${sample_id}!"
    maxForks 1

    input:
    val(greeting)

    output:
    path("${greeting}.txt"), emit: greeting
    
    script:
    """
    echo ${greeting} > "${greeting}.txt"
    """
}