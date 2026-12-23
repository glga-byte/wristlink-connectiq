import Toybox.Graphics;
import Toybox.Lang;

class StatusView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    protected function buildLayout(m) {
        var layout = [];
        var status = DemoData.status() as Dictionary<String, String>;
        var cardY = m.y(106, 170);
        var cardHeight = 38;
        var gap = m.y(5, 16);
        var labels = [UiFactory.string(Rez.Strings.PhoneLink), UiFactory.string(Rez.Strings.LastAck), UiFactory.string(Rez.Strings.Contract)] as Array<String>;
        var values = [status["phoneLink"], status["lastAck"], status["contract"]] as Array<String>;

        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.StatusEyebrow), m, m.y(32, 58), Graphics.FONT_XTINY, UiTheme.TEAL));
        layout.add(UiFactory.centeredText(status["readiness"], m, m.y(52, 86), Graphics.FONT_LARGE, UiTheme.INK));
        layout.add(new UiProgressDrawable(m.contentX + 12, m.y(94, 138), m.contentWidth - 24, 72, UiTheme.BORDER_LIGHT, UiTheme.ACCENT));
        for (var i = 0; i < labels.size(); i += 1) {
            var y = cardY + (i * (cardHeight + gap));
            layout.add(new UiInfoRowDrawable(m.contentX, y, m.contentWidth, cardHeight, labels[i], values[i]));
        }
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.BackReturnsToMenu), m, m.y(236, 360), Graphics.FONT_XTINY, UiTheme.MUTED_LIGHT));
        return layout;
    }
}
