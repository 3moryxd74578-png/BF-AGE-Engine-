
package;

import flixel.FlxGame;
import flixel.FlxState;
import flixel.FlxG;
import flixel.FlxSprite;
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

class Lang
{
    public static var language:String = "ar";

    public static function init():Void
    {
        FlxG.save.bind("BFAGEEngine");

        if (FlxG.save.data.language == null)
        {
            FlxG.save.data.language = "ar";
            FlxG.save.flush();
        }

        language = FlxG.save.data.language;
    }

    public static function setLanguage(value:String):Void
    {
        language = value;
        FlxG.save.data.language = value;
        FlxG.save.flush();
    }

    public static function get(key:String):String
    {
        var arabic = language == "ar";

        return switch (key)
        {
            case "title": arabic ? "محرك BF AGE" : "BF AGE ENGINE";
            case "play": arabic ? "اللعب" : "Play";
            case "freeplay": arabic ? "اللعب الحر" : "Freeplay";
            case "mods": arabic ? "المودات" : "Mods";
            case "options": arabic ? "الإعدادات" : "Options";
            case "chart": arabic ? "محرر الشارت" : "Chart Editor";
            case "language": arabic ? "اللغة" : "Language";
            case "arabic": "العربية";
            case "english": "English";
            case "back": arabic ? "رجوع" : "Back";
            case "coming": arabic ? "قريبًا" : "Coming Soon";
            default: key;
        }
    }
}

class MenuState extends FlxState
{
    override public function create():Void
    {
        super.create();

        Lang.init();
        drawBackground();

        var title = new FlxText(0, 85, 1280, Lang.get("title"), 52);
        title.setFormat(null, 52, FlxColor.WHITE, CENTER);
        add(title);

        var subtitle = new FlxText(0, 150, 1280,
            "Friday Night Funkin' Engine", 22);
        subtitle.setFormat(null, 22, FlxColor.CYAN, CENTER);
        add(subtitle);

        addMenuButton(Lang.get("play"), 250, function()
            openComingSoon());

        addMenuButton(Lang.get("freeplay"), 325, function()
            openComingSoon());

        addMenuButton(Lang.get("mods"), 400, function()
            openComingSoon());

        addMenuButton(Lang.get("chart"), 475, function()
            openComingSoon());

        addMenuButton(Lang.get("options"), 550, function()
            FlxG.switchState(new OptionsState()));
    }

    function drawBackground():Void
    {
        FlxG.camera.bgColor = FlxColor.fromRGB(12, 12, 20);
    }

    function addMenuButton(label:String, y:Float, action:Void->Void):Void
    {
        var button = new FlxButton(460, y, label, action);
        button.setSize(360, 55);
        button.label.size = 24;
        add(button);
    }

    function openComingSoon():Void
    {
        FlxG.switchState(new ComingSoonState());
    }
}

class OptionsState extends FlxState
{
    override public function create():Void
    {
        super.create();

        FlxG.camera.bgColor = FlxColor.fromRGB(12, 12, 20);

        var title = new FlxText(0, 100, 1280, Lang.get("options"), 48);
        title.setFormat(null, 48, FlxColor.WHITE, CENTER);
        add(title);

        var language = new FlxText(0, 230, 1280,
            Lang.get("language"), 28);
        language.setFormat(null, 28, FlxColor.CYAN, CENTER);
        add(language);

        addLanguageButton(Lang.get("arabic"), 310, "ar");
        addLanguageButton(Lang.get("english"), 390, "en");

        var back = new FlxButton(490, 530, Lang.get("back"), function()
        {
            FlxG.switchState(new MenuState());
        });

        back.setSize(300, 55);
        back.label.size = 24;
        add(back);
    }

    function addLanguageButton(label:String, y:Float, value:String):Void
    {
        var button = new FlxButton(490, y, label, function()
        {
            Lang.setLanguage(value);
            FlxG.switchState(new OptionsState());
        });

        button.setSize(300, 55);
        button.label.size = 24;
        add(button);
    }
}

class ComingSoonState extends FlxState
{
    override public function create():Void
    {
        super.create();

        FlxG.camera.bgColor = FlxColor.fromRGB(12, 12, 20);

        var message = new FlxText(0, 280, 1280,
            Lang.get("coming"), 42);

        message.setFormat(null, 42, FlxColor.CYAN, CENTER);
        add(message);

        var back = new FlxButton(490, 390, Lang.get("back"), function()
        {
            FlxG.switchState(new MenuState());
        });

        back.setSize(300, 55);
        back.label.size = 24;
        add(back);
    }
}
