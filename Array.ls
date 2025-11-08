
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { map, filter } = dependency 'prelude.Array'

    { argerror, argtype } = create-error-context 'value.Array'

    array-size = (array) -> argtype '<Array>' {array} ; array.length

    array-items-are-unique = (array) ->

      existing-items = {}

      for item in (argtype '<Array>' {array})

        existing-item = existing-items[ item ]

        if existing-item isnt void then return no else existing-items[ item ] = yes

      yes

    first-array-item = (array) -> return null if (argtype '<Array>' {array} .length) < 1 ; [ first-item ] = array ; first-item

    last-array-item = (array) -> return null if (argtype '<Array>' {array} .length) < 1 ; array[ * - 1 ]

    map-array-items = (array, mapping-function) -> map (argtype '<Array>' {array}), (argtype '<Function>' {mapping-function})

    keep-array-items = (array, predicate) -> filter (argtype '<Array>' {array}), (argtype '<Function>' {predicate})

    drop-array-items = (array, predicate) -> keep-array-items array, -> not predicate ...

    drop-first-array-items = (array, count = 1) -> argtype '<Number>' {count} ; array `drop-array-items` (item, index) -> index < count

    drop-last-array-items = (array, count = 1) -> argtype '<Number>' {count} ; drop-array-items array, (item, index, array) -> index >= array.length - count

    each-array-item = (array, procedure) ->

      argtype '<Array>' {array} ; argtype '<Function>' {procedure}
      for item, index in array => procedure item, index, array
      array

    find-array-item = (array, predicate, initial-item-index = 0) ->

      argtype '<Function>' {predicate} ; argtype '<Number>' {initial-item-index} ; argtype '<Array>' {array}
      for item, index in array when index >= initial-item-index and predicate item, index, array => return item
      null

    append-items = (head, ...tails) -> for item in tails => head.push.apply head, item

    repeat-array-item = (times, item-fn) -> argtype '<Function>' {item-generator-function} ; [ (item-generator-function!) for i til (argtype '<Number>' {times}) ]

    clone-array = (array) -> [ (item) for item in (argtype '<Array>' {array}) ]

    fold-array-items = (array, initial-value, folding-function) ->

      folded-value = initial-value ; argtype '<Function>' {folding-function} ; for item, index in (argtype '<Array>' {array}) => folded-value = folding-function folded-value, item, index, array
      folded-value

    insert-array-items = (array, index, elements) ->

      argtype '<Array>' {array} ; argtype '<Number>' {index} ; argtype '<Array>' {elements}

        |> (.slice 0, index)
        |> (.concat elements)
        |> (.concat array.slice index)

    split-array-by-item = (array, separator-item) ->

      segments = [] ; current-segment = []

      for item in array

        if item is separator-item
          segments.push current-segment ; current-segment = []
        else
          current-segment.push item

      segments

        ..push current-segment

    array-items-ordered-by = (array, fn) ->

      array.concat!sort (x, y) ->

        fx = fn x, y ; fy = fn y, x

        switch

          | fx > fy => 1
          | fx < fy => -1

          else 0

    {
      array-size,
      array-items-are-unique,
      first-array-item, last-array-item,
      map-array-items,
      keep-array-items, drop-array-items, drop-first-array-items, drop-last-array-items,
      each-array-item,
      find-array-item,
      append-items, insert-array-items,
      repeat-array-item,
      clone-array,
      fold-array-items,
      split-array-by-item,
      array-items-ordered-by
    }