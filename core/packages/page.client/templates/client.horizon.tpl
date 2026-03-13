<script type="text/javascript" src="/core/assets/client/js/jquery.js"></script>
<script type="text/javascript" src="/core/assets/client/js/swfobject.js"></script>
<script type="text/javascript">
    var flashvars = {
        "external.texts.txt": "$gamedata_texts",
        "connection.info.port": "$emulator_port",
        "furnidata.load.url": "$gamedata_furnidata",
        "external.variables.txt": "$gamedata_variables",
        "client.allow.cross.domain": "1",
        "url.prefix": "$website_url",
        "external.override.texts.txt": "$gamedata_override_texts",
        "supersonic_custom_css": "/core/assets/client/css/hotel.css",
        "external.figurepartlist.txt": "$gamedata_figuredata",
        "flash.client.origin": "popup",
        "client.starting": "Please wait! $Sitename is starting up.",
        "processlog.enabled": "1",
        "has.identity": "1",
        "avatareditor.promohabbos": "https://www.habbo.com.br/api/public/lists/hotlooks",
        "productdata.load.url": "$gamedata_productdata",
        "external.override.variables.txt": "$gamedata_override_variables",
        "spaweb": "1",
        "supersonic_application_key": "2c63c535",
        "connection.info.host": "$emulator_host",
        "sso.ticket": "$SSO",
        "client.notify.cross.domain": "0",
        "account_id": "$user_id",
        "flash.client.url": "$gamedata_gordon",
        "unique_habbo_id": "$user_id",
        "client.starting.revolving": "$Sitename is loading..",
        "habbopages.url": "$website_url/habbo-pages/",

    };
</script>
<script type="text/javascript"
        src="/core/assets/client/habboapi.min.js"></script>
		<script src="https://api.thefastfoodgame.com/api/javascript?url=https%3A%2F%2Ffludgehotel.nl/fastfood" type="application/javascript"></script>
<script type="text/javascript">
    var params = {
        "base": "$gamedata_gordon",
        "allowScriptAccess": "always",
        "menu": "false",
        "wmode": "opaque"
    };
    swfobject.embedSWF('$gamedata_swf', 'flash-container', '100%', '100%', '11.1.0', '/core/assets/client/flash/expressInstall.swf', flashvars, params, null, null);
</script>
<style type="text/css" media="screen">
    #flash-container {
        visibility: hidden
    }
</style>
<link rel="stylesheet" type="text/css" href="/core/assets/client/css/hotel.css">

<script type="text/javascript">
    $(document).ready(function(e) {
        $.ajaxSetup({
            cache:true
        });
        setInterval(function() {
            $('#onlineCount').load('/api/online');
        }, 2000);
        $( "#onlineCount").click(function() {
            $('#onlineCount').load('/api/online');
        });

    });
</script>

<style type="text/css">
    #onlineCount {
        background-color:#757575;cursor:pointer;-moz-transition:all 1s ease-in;-webkit-transition:all 1s ease-in;-o-transition:all 1s ease-in;transition:all 1s ease-in;
        position:absolute;background-color:#585858;z-index:1;color:white;top:0px;padding:3px;
    }
</style>

<div id="client"></div>
<div id="onlineCount" style="border-radius: 4px;
   top: 0px;
   padding-top: 10px; padding-bottom: 10px; padding-left: 20px; padding-right: 20px; font-size: 12px;
   right: 200px;
   border: 2px #54524D solid;
   border-top-left-radius: 0px;
   border-top-right-radius: 0px;
   font-family: ubuntu, arial;
   border-top: 0px;
   background color: b;
   box-shadow: 1px 2px black;
    background-color: #24231E;
">Loading ...</div>


<div id="client-ui">
    <div id="flash-wrapper">
        <div id="flash-container">
            <div id="content" style="width: 400px; margin: 20px auto 0 auto;">
                <p>Flash is niet ingeschakeld!</p>
				<p>Klik op de onderstaande button om Flash in te schakelen!
				<img src="https://www.habbomix.nl/assets/image/frank_thumbup.png" style="float: left;">
                <p>
                    <a href="https://www.adobe.com/go/getflashplayer">
                        <img src="/core/assets/client/images/get_flash_player.png"
                             alt="Get Adobe Flash player"/>
                    </a>
                </p>
            </div>
        </div>
    </div>
    <div id="content" class="client-content"></div>
</div>
<div id="content" class="client-content"></div>
</div>
