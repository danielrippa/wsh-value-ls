
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { create-regexp } = dependency 'value.string.RegExp'
    { build-path } = dependency 'os.filesystem.Path'
    { circumfix } = dependency 'value.string.Brackets'

    { argtype } = create-error-context 'value.string.Glob'

    slash = -> build-path [ '', it ]

    escape-regexp = create-regexp build-path <[ ([.^$+ - [ ]{}() ]> ++ [ slash '])' ]

    star-regexp = create-regexp slash '*'
    qmark-regexp = create-regexp slash '?'

    glob-to-regexp = (glob-pattern, ignore-case = yes) ->

      regexp-string = (argtype '<String>' {glob-pattern}) |> (.replace escape-regexp, slash '$1') |> (.replace star-regexp, '.*') |> (.replace qmark-regexp, '.')

      ignore-case-flag = if (argtype '<Boolean>' {ignore-case}) then 'i' else ''

      create-regexp (circumfix regexp-string, <[ ^ $ ]>), "g#ignore-case-flag"

    string-matches-glob = (string, glob-pattern, ignore-case = yes) -> glob-to-regexp glob-pattern, ignore-case .test string

    {
      string-matches-glob
    }