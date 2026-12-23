import Toybox.Graphics;

class ReceivedTimerView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    public function isDark() {
        return true;
    }

    protected function buildLayout(m) {
        var layout = [];
        var started = _session.timerOutcome().equals(DemoSessionState.TIMER_STARTED);
        layout.add(UiFactory.centeredText(UiFactory.string(started ? Rez.Strings.TimerStarted : Rez.Strings.TimerReceived), m, m.y(48, 108), Graphics.FONT_XTINY, UiTheme.ACCENT));
        var durationFont = m.isRound ? Graphics.FONT_NUMBER_MEDIUM : UiTypography.TIMER;
        layout.add(UiFactory.centeredText(DemoData.TIMER_DURATION_LABEL, m, m.y(74, 144), durationFont, Graphics.COLOR_WHITE));
        layout.add(UiFactory.centeredText(DemoData.TIMER_LABEL, m, m.y(150, 238), Graphics.FONT_SMALL, Graphics.COLOR_WHITE));
        layout.add(new UiProgressDrawable(m.contentX + 18, m.y(184, 280), m.contentWidth - 36, 34, UiTheme.BORDER_DARK, UiTheme.ACCENT));
        layout.add(UiFactory.button(started ? UiFactory.string(Rez.Strings.Done) : UiFactory.string(Rez.Strings.StartTimer), :primary, :onPrimary, (m.width - 168) / 2, m.y(202, 306), 168, 44, true, true));
        return layout;
    }

    public function activate(action) {
        if (action == :primary) {
            if (_session.timerOutcome().equals(DemoSessionState.TIMER_STARTED)) {
                _navigator.back();
            } else {
                _session.startTimer();
                rebuild();
            }
            return true;
        }
        return false;
    }
}
