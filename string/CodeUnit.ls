
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { fold-array-items: fold } = dependency 'value.Array'

    { argtype } = create-error-context 'value.string.CodeUnit'

    high-surrogate = start: 0xd800, end: 0xdbff
    low-surrogate = start: 0xdc00, end: 0xdfff

    needs-pair = (codeunit) -> codeunit >= high-surrogate.start and codeunit <= high-surrogate.end

    completes-pair = (codeunit) -> codeunit >= low-surrogate.start and codeunit <= low-surrogate.end

    #

    codeunits-as-codeunit-sequence = (codeunits) ->

      fold codeunits, { sequence: [], consumed: no }, (accumulator, codeunit, index) ->

        { consumed: was-consumed } = accumulator ; has-next = index + 1 < codeunits.length

        next-completes = has-next and completes-pair codeunits[ index + 1 ]
        is-surrogate-pair = needs-pair codeunit and next-completes

        switch

          | was-consumed =>

            accumulator

              ..consumed = no

          | is-surrogate-pair =>

            accumulator

              ..sequence.push [ codeunit, codeunits[ index + 1 ] ]
              ..consumed = yes

          else

            accumulator

              ..sequence.push [ codeunit ]

      .sequence

    string-as-codeunit-sequence = (string) -> string |> string-as-char-code-array |> codeunits-as-codeunit-sequence

    codeunit-element-as-char = (element) -> String.from-char-code.apply null, element

    codeunit-sequence-as-logical-character-array = (sequence) -> [ codeunit-element-as-char element for element in sequence ]

    codeunit-sequence-as-string = (sequence) -> sequence |> codeunit-sequence-as-logical-character-array |> (* '')

    string-as-char-code-array = (string) -> string => return [ ..char-code-at index for index from 0 til ..length ]

    with-string-sequence = (string, callback) -> string |> string-as-codeunit-sequence |> callback

    #

    string-as-chars = (string) -> with-string-sequence (argtype '<String>' {string}), codeunit-sequence-as-logical-character-array

    codeunits-as-string = (codeunits) -> (argtype '[ *:Number ]' {codeunits}) |> codeunits-as-codeunit-sequence |> codeunit-sequence-as-string

    codeunit-as-string = (codeunit) -> codeunits-as-string [ codeunit ]

    {
      string-as-chars,
      codeunits-as-string, codeunit-as-string
    }