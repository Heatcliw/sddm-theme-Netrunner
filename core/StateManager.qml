import QtQuick 2.15

QtObject {
    id: manager

    enum State {
        Booting,
        Standby,
        Breach,
        Authentication,
        Verifying,
        Recovery,
        SessionStart
    }

    property int currentState: StateManager.Booting
    property int previousState: StateManager.Booting

    signal transitioned(int from, int to)
    signal transitionRejected(int from, int to)

    function canTransition(next) {
        switch (currentState) {
        case StateManager.Booting:
            return next === StateManager.Standby
                || next === StateManager.Recovery;

        case StateManager.Standby:
            return next === StateManager.Breach
                || next === StateManager.Authentication
                || next === StateManager.Recovery;

        case StateManager.Breach:
            return next === StateManager.Authentication
                || next === StateManager.Standby
                || next === StateManager.Recovery;

        case StateManager.Authentication:
            return next === StateManager.Verifying
                || next === StateManager.Standby
                || next === StateManager.Recovery;

        case StateManager.Verifying:
            return next === StateManager.Authentication
                || next === StateManager.SessionStart
                || next === StateManager.Recovery;

        case StateManager.Recovery:
            return next === StateManager.Authentication
                || next === StateManager.Standby;

        case StateManager.SessionStart:
            return false;

        default:
            return false;
        }
    }

    function transition(next) {
        if (!canTransition(next)) {
            transitionRejected(currentState, next);
            return false;
        }

        previousState = currentState;
        currentState = next;

        transitioned(previousState, currentState);

        return true;
    }
}
