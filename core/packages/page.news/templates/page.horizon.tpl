<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-info">
                    <i class="fa fa-newspaper"></i>
                    Archief
                </div>
                <div class="card-body">
                    <b>Nieuws:</b><br />
                    <?php
                    $SQL1 = CMS::$SQL->Query("SELECT * FROM cms_news ORDER BY id DESC");
                    while ($SQL1R = $SQL1->fetch_object()) {
                        echo '<a style="text-decoration: none;" href="/news/' . $SQL1R->id . '"><i class="fa fa-arrow-right"></i> ' . $SQL1R->title . '</a><br />';
                    }
                    ?>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="card">
                <div class="card-header h-white bg-primary">
                    <i class="fa fa-info-circle"></i>
                    $title
                    <div class="float-right">
                        <i class="fa fa-user"></i> $author
                    </div>
                </div>
                <div class="card-body row">
                    <div class="col-md-2">
                        <center>
                            <b>Schrijver</b>
                            <img class="news-page-author-look" src="https://www.habbo.com/habbo-imaging/avatarimage?hb=image&figure=$author_look&headonly=0&direction=2&gesture=sml&action=wav&head_direction=3&size=m" />
                        </center>
                    </div>
                    <div class="col-md-10">
                        $content
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>