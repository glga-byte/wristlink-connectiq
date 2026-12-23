import Toybox.Graphics;
import Toybox.Lang;

class RecentItemsView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    protected function buildLayout(m) {
        var layout = [];
        var titleY = m.y(42, 64);
        var rowY = m.y(82, 122);
        var rowHeight = m.y(46, 56);
        var gap = m.y(5, 16);
        var items = _session.recentItems() as Array<DemoItem>;

        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.MenuEyebrow), m, titleY - 18, Graphics.FONT_XTINY, UiTheme.TEAL));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.RecentItemsTitle), m, titleY, Graphics.FONT_LARGE, UiTheme.INK));
        for (var i = 0; i < items.size(); i += 1) {
            layout.add(UiFactory.row(items[i], i, m.contentX, rowY + (i * (rowHeight + gap)), m.contentWidth, rowHeight));
        }
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.SelectOpensItem), m, m.y(240, 338), Graphics.FONT_XTINY, UiTheme.MUTED_LIGHT));
        return layout;
    }

    public function activate(action) {
        if (action instanceof Number) {
            var route = _navigator.routeForRecentIndex(action);
            if (route != null) {
                _navigator.showRoute(route);
                return true;
            }
        }
        return false;
    }
}
