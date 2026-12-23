import Toybox.Graphics;

class ReceivedNoteView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    public function isDark() {
        return true;
    }

    protected function buildLayout(m) {
        var layout = [];
        var iconSize = 42;
        var iconY = m.y(28, 82);
        var iconX = (m.width - iconSize) / 2;
        layout.add(new UiIconDrawable(iconX, iconY, iconSize, UiTheme.ACCENT, UiTheme.INK, UiIconKind.NOTE));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.NoteReceived), m, m.y(76, 144), UiTypography.EYEBROW, UiTheme.ACCENT));
        layout.add(UiFactory.centeredText(DemoData.NOTE_TITLE, m, m.y(98, 174), Graphics.FONT_MEDIUM, Graphics.COLOR_WHITE));
        layout.add(UiFactory.textArea(DemoData.NOTE_BODY, m.contentX, m.y(136, 220), m.contentWidth, m.y(68, 82), [Graphics.FONT_TINY, Graphics.FONT_TINY], Graphics.COLOR_WHITE, Graphics.TEXT_JUSTIFY_CENTER));
        layout.add(UiFactory.button(UiFactory.string(Rez.Strings.SaveNote), :primary, :onPrimary, (m.width - 154) / 2, m.y(210, 310), 154, 42, true, true));
        return layout;
    }

    public function activate(action) {
        if (action == :primary) {
            _session.saveReceivedNote();
            _navigator.showRoute(AppRoute.ROUTE_NOTES);
            return true;
        }
        return false;
    }
}
