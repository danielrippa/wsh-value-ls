
  do ->

    { create-error-context } = dependency 'prelude.error.Context'

    { argtype } = create-error-context 'value.string.Brackets'

    circumfix = (stem, affixes) ->

      [ prefix, suffix = prefix ] = (argtype '<Array>' {affixes}) ; argtype '[ String String ]', affixes: [ prefix, suffix ] ; "#prefix#{ (argtype '<String>' {stem}) }#suffix"

    wrap = -> circumfix _ , it / ''

    [ curly-brackets, square-brackets, round-brackets, angle-brackets ] = [ (wrap chars) for chars in '{} [] () <>' / ' ' ]

    [ single-quotes, double-quotes ] = [ (wrap chars) for chars in <[ ' " ]> ]

    {
      circumfix,
      curly-brackets, square-brackets, round-brackets, angle-brackets,
      single-quotes, double-quotes
    }
