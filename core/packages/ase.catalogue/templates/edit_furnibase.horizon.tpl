<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="/ase/catalogue">Catalogue</a></li>
    <li class="breadcrumb-item active">Edit base data</li>
</ol>

<div class="container-fluid">

    <div class="row">
        <div class="col-md-12">

            <div class="card">
                <div class="card-body">
                    <form class="row" action="" method="post">
                        <input name="edit" value="set" type="hidden" required />
                        <?php
                        $url = substr(CMS::$Router->Request->SubUrls[0], 1);
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM items_base WHERE id = $url LIMIT 1");
                        while ($SQL1R = $SQL1->fetch_assoc()) {
                        foreach($SQL1R as $column => $value) {
                        echo '
                        <div class="col-md-6">
                            <small>'.$column.'</small>
                            <input name="'.$column.'" class="form-control" value="'.$value.'" />
                            <br />
                        </div>
                        ';
                        }
                        }
                        ?>
                        <div class="col-md-12">
                            <hr />
                            <div class="float-right">
                                <button type="submit" class="btn btn-success">
                                    <i class="fa fa-save"></i> Save!
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>
</section>
</div>