import Toybox.Graphics;
import Toybox.Lang;

class AboutView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    protected function buildLayout(m) {
        var layout = [];
        var about = DemoData.about() as Dictionary<String, String>;
        var iconSize = 30;
        var iconY = m.y(22, 64);
        var iconX = (m.width - iconSize) / 2;
        var cardY = m.y(112, 190);
        var cardHeight = m.y(30, 40);
        var gap = m.y(5, 14);
        var labels = [UiFactory.string(Rez.Strings.App), UiFactory.string(Rez.Strings.Contract)] as Array<String>;
        var values = [about["platform"], about["contract"]] as Array<String>;

        layout.add(new UiIconDrawable(iconX, iconY, iconSize, UiTheme.INK, Graphics.COLOR_WHITE, UiIconKind.LOGO));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.AboutEyebrow), m, m.y(58, 112), Graphics.FONT_XTINY, UiTheme.TEAL));
        layout.add(UiFactory.centeredText(about["name"], m, m.y(75, 140), Graphics.FONT_LARGE, UiTheme.INK));
        for (var i = 0; i < labels.size(); i += 1) {
            var y = cardY + (i * (cardHeight + gap));
            layout.add(new UiInfoRowDrawable(m.contentX, y, m.contentWidth, cardHeight, labels[i], values[i]));
        }

        var uuid = about["uuid"];
        var uuidY = cardY + 2 * (cardHeight + gap);
        var uuidWidth = m.y(190, 250);
        layout.add(new UiCardDrawable(m.centerX - uuidWidth / 2, uuidY, uuidWidth, 54, UiTheme.LIGHT_SURFACE, UiTheme.BORDER_LIGHT));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.Uuid), m, uuidY + 3, Graphics.FONT_XTINY, UiTheme.INK));
        layout.add(UiFactory.centeredText(uuid.substring(0, 16), m, uuidY + 20, Graphics.FONT_XTINY, UiTheme.MUTED_LIGHT));
        layout.add(UiFactory.centeredText(uuid.substring(16, 32), m, uuidY + 36, Graphics.FONT_XTINY, UiTheme.MUTED_LIGHT));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.BackReturnsToMenu), m, m.y(242, 372), Graphics.FONT_XTINY, UiTheme.MUTED_LIGHT));
        return layout;
    }
}
