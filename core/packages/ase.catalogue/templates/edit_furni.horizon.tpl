<?php $url = substr(CMS::$Router->Request->SubUrls[0], 1); ?>

<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="/ase/catalogue">Catalogue</a></li>
    <li class="breadcrumb-item active">Edit furni "$catalog_name"</li>
</ol>

<div class="container-fluid">
    <script>
        $(document).ready(function() {
            $('.select2').select2({theme: 'bootstrap'});
        });
    </script>
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-body">
                    <form class="row" action="" method="post">
                        <input name="edit_id" value="$edit_id" type="hidden" required />
                        <div class="col-md-6">
                            <small>Page ID</small>
                            <select name="page_id" class="form-control select2">

                                <?php
                                    $SQL1 = CMS::$SQL->Query("SELECT * FROM catalog_pages");
                                    while ($SQL1R = $SQL1->fetch_object()) {
                                        echo '<option value="'.$SQL1R->id.'">'.$SQL1R->caption.'</option>';
                                    }
                                ?>
                            </select>
<!--                            <input name="page_id" class="form-control" value="$page_id" required />-->
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>Item IDs</small>
                            <input name="item_ids" class="form-control" value="$item_ids" required />
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>Catalog name</small>
                            <input name="catalog_name" class="form-control" value="$catalog_name" required />
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>Cost credits</small>
                            <input name="cost_credits" class="form-control" value="$cost_credits" required />
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>Cost points</small>
                            <input name="cost_points" class="form-control" value="$cost_points" required />
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>Cost type</small>
                            <input name="points_type" class="form-control" value="$points_type" required />
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>Amount</small>
                            <input name="amount" class="form-control" value="$amount" required />
                            <br />
                        </div>
                        <div class="col-md-6">
                            <small>More settings</small>
                            <a href="/ase/catalogue/furni/base/$item_ids" class="btn btn-block btn-primary">Edit items base</a>
                            <br />
                        </div>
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