package;

import flixel.FlxGame;
import flixel.FlxState;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;

class Main extends FlxGame
{
    public function new()
    {
        super(1280, 720, StartState);
    }
}

class StartState extends FlxState
{
    override public function create():Void
    {
        super.create();

        FlxG.camera.bgColor = FlxColor.fromRGB(12, 12, 20);

        var title = new FlxText(0, 260, FlxG.width,
            "BF AGE ENGINE", 48);

        title.setFormat(null, 48, FlxColor.WHITE, CENTER);

        add(title);

        var subtitle = new FlxText(0, 340, FlxG.width,
            "Friday Night Funkin Engine", 24);

        subtitle.setFormat(null, 24, FlxColor.CYAN, CENTER);

        add(subtitle);
    }
}
