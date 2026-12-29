
package;

import flixel.FlxGame;
import flixel.FlxState;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.ui.FlxButton;
import flixel.util.FlxColor;

class Main extends FlxGame
{
    public function new()
    {
        super(1280, 720, MenuState);
    }
}

class MenuState extends FlxState
{
    override public function create():Void
    {
        super.create();

        FlxG.camera.bgColor = FlxColor.fromRGB(12, 12, 20);

        var title = new FlxText(
            0, 100, 1280, "BF AGE ENGINE", 52
        );
        title.setFormat(null, 52, FlxColor.WHITE, CENTER);
        add(title);

        var subtitle = new FlxText(
            0, 165, 1280, "Friday Night Funkin Engine", 22
        );
        subtitle.setFormat(null, 22, FlxColor.CYAN, CENTER);
        add(subtitle);

        addButton("Play", 250, function()
        {
            openPage("Play");
        });

        addButton("Freeplay", 320, function()
        {
            openPage("Freeplay");
        });

        addButton("Mods", 390, function()
        {
            openPage("Mods");
        });

        addButton("Chart Editor", 460, function()
        {
            openPage("Chart Editor");
        });

        addButton("Import Assets ZIP", 530, function()
        {
            openPage("Assets Importer - Android integration pending");
        });

        addButton("Options", 600, function()
        {
            openPage("Options");
        });
    }

    function addButton(
        label:String,
        y:Float,
        action:Void->Void
    ):Void
    {
        var button = new FlxButton(460, y, label, action);
        button.setSize(360, 52);
        button.label.size = 22;
        add(button);
    }

    function openPage(message:String):Void
    {
        FlxG.switchState(new InfoState(message));
    }
}

class InfoState extends FlxState
{
    var message:String;

    public function new(value:String)
    {
        super();
        message = value;
    }

    override public function create():Void
    {
        super.create();

        FlxG.camera.bgColor = FlxColor.fromRGB(12, 12, 20);

        var title = new FlxText(
            0, 280, 1280, message, 32
        );
        title.setFormat(null, 32, FlxColor.CYAN, CENTER);
        add(title);

        var back = new FlxButton(490, 390, "Back", function()
        {
            FlxG.switchState(new MenuState());
        });

        back.setSize(300, 55);
        back.label.size = 24;
        add(back);
    }
}
