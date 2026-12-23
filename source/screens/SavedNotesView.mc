import Toybox.Graphics;
import Toybox.Lang;

class SavedNotesView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    protected function buildLayout(m) {
        var layout = [];
        var note = _session.selectedNote();
        var iconSize = 36;
        var iconY = m.y(24, 64);
        var iconX = (m.width - iconSize) / 2;
        var bodyY = m.y(120, 190);
        var buttonY = m.y(208, 324);
        var noteNumber = _session.selectedNoteIndex() + 1;

        layout.add(new UiIconDrawable(iconX, iconY, iconSize, UiTheme.INK, Graphics.COLOR_WHITE, UiIconKind.NOTE));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.SavedNotesEyebrow), m, m.y(66, 112), Graphics.FONT_XTINY, UiTheme.TEAL));
        layout.add(UiFactory.centeredText(note.title, m, m.y(88, 138), Graphics.FONT_SMALL, UiTheme.INK));
        layout.add(UiFactory.textArea(note.body, m.contentX, bodyY, m.contentWidth, m.y(58, 82), [Graphics.FONT_TINY, Graphics.FONT_XTINY], UiTheme.INK, Graphics.TEXT_JUSTIFY_CENTER));
        layout.add(new UiCardDrawable(m.centerX - 85, m.y(178, 284), 170, 23, UiTheme.LIGHT_SURFACE, UiTheme.BORDER_LIGHT));
        var summary = Lang.format(UiFactory.string(Rez.Strings.SavedNoteSummary), [noteNumber, _session.noteCount(), note.savedSummary]);
        layout.add(UiFactory.centeredText(summary, m, m.y(181, 287), Graphics.FONT_XTINY, UiTheme.MUTED_LIGHT));
        layout.add(UiFactory.button(UiFactory.string(Rez.Strings.Next), :primary, :onPrimary, (m.width / 2) - 82, buttonY, 72, 40, false, true));
        layout.add(UiFactory.button(UiFactory.string(Rez.Strings.Menu), :secondary, :onSecondary, (m.width / 2) + 2, buttonY, 80, 40, false, false));
        return layout;
    }

    public function activate(action) {
        if (action == :primary) {
            _session.selectNextNote();
            rebuild();
            return true;
        } else if (action == :secondary) {
            _navigator.showMenu();
            return true;
        }
        return false;
    }
}
