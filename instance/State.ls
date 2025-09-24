
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { camel-case, kebab-case } = dependency 'value.string.Case'
    { create-notifier } = dependency 'value.instance.Notifier'

    { argtype, argerror } = create-error-context 'value.instance.State'

    #

    validate-state-names = (states) ->

      states-csv = (argtype '[ *:String ]' {states}) * ', ' ; throw argerror {states} "must declare at least two state names" if states.length < 2

      for state in states

        throw argerror {state} "appears more than once in the state in #states-csv" \
          if (array-item-indices states, state .length) > 1

    validate-state-transitions = (states, transitions) ->

      for transition-name, states-pair of transitions

        try argtype '[ String String ]' {states-pair} catch error => throw argerror {states-pair} "must declare a source and a target state", error

        [ source-state, target-state ] = states-pair

        throw argerror {source-state} "cannot transition to itself" \
          if source-state is target-state

        throw argerror {source-state} "must be one of states #states-csv" \
          unless source-state in states

        throw argerror {target-state} "must be one of states #states-csv" \
          unless target-state in states

    validate-state-machine = (states, transitions) ->

      validate-state-names states
      validate-state-transitions states, transitions

    validate-state-transition = (state-names, transitions, transition-name, from-state, to-state) ->

      throw argerror {transition-name} "is already used by an existing transition" if transitions[ transition-name ] isnt void

      new-transitions = {} ; for k, v of transitions => new-transitions[k] = v
      new-transitions[ transition-name ] = [ from-state, to-state ]

      validate-state-machine state-names, new-transitions

    validate-state-name = (states, new-state-name) ->

      throw argerror {new-state-name} "is already used by an existing state" if new-state-name in states

      validate-state-names states.concat [new-state-name]

    #

    create-state = (states, transitions, name = 'state') ->

      validate-state-machine states, transitions ; member-name = camel-case argtype '<String>' {name}

      current-state = states.0

      state-events = get-state-events states ; transition-events = get-transition-events transitions

      state-notifier = create-notifier state-events ; transition-notifier = create-notifier transition-events

      instance = {} ; states-lookup = {}

      attach-event-handlers instance, state-notifier, state-events
      attach-event-handlers instance, transition-notifier, transition-events

      for name, transition of transitions

        [ source, target ] = transition

        do (transition-name = name, source-state = source, target-state = target) ->

          lookup = states-lookup[ source-state ]

          if lookup is void => states-lookup[ source-state ] := transition-name

          states-lookup[ source-state ][ target-state ] := yes

          instance[ camel-case transition-name ] = ->

            throw argerror {transition-name} " is not a valid transition from current state '#current-state'" \
              if current-state isnt source-state

            transition-notifier.notify [ "before-" + kebab-case transition-name ], source-state, target-state
            state-notifier.notify [ "leave-" + kebab-case source-state ], source-state, target-state

            current-state := target-state

            state-notifier.notify [ "enter-" + kebab-case target-state ], source-state, target-state
            transition-notifier.notify [ "after-" + kebab-case transition-name ], source-state, target-state

      transition.transition-to = (target-state) ->

        transition-name = states-lookup[ current-state ][ target-state ]

        throw argerror {target-state} "canot be transitioned into from current state '#current-state'" \
          if transition-name is void

        instance[ camel-case transition-name ]!

      throw arg-error {member-name} "collides with existing members #{ member-names * ', ' }" \
        if member-name in object-member-names instance

      instance[ camel-case member-name ] = -> current-state

      instance

    {
      create-state,
      validate-state-machine,
      validate-state-names,
      validate-state-transitions,
      validate-state-transition,
      validate-state-name
    }
