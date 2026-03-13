
<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="/ase/catalogue">Catalogue</a></li>
    <li class="breadcrumb-item active">Edit "$caption"</li>

</ol>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-body">
                    <form class="row" action="" method="post">
                        <input name="edit_id" value="$id" type="hidden" required />
                        <div class="col-md-6">
                            <input name="parent_id" value="$parent_id" class="form-control" required />
                            <small>Parent ID</small>
                            <br /><br />
                            <input name="caption" value="$caption" class="form-control" required />
                            <small>Caption</small>
                            <br /><br />
                            <input name="icon_color" value="$icon_color" class="form-control" required />
                            <small>Icon Color</small>
                            <br /><br />
                            <input name="icon_image" value="$icon_image" class="form-control" required />
                            <small>Icon Image</small>
                            <br /><br />
                            <input name="min_rank" value="$min_rank" class="form-control" required />
                            <small>Min. Rank</small>
                            <br /><br />
                            <input name="order_num" value="$order_num" class="form-control" required />
                            <small>Order Num.</small>
                            <br /><br />
                            <input name="enabled" value="$enabled" class="form-control" required />
                            <small>Page Enabled</small>
                            <br /><br />
                            <input name="visible" value="$visible" class="form-control" required />
                            <small>Page Visible</small>
                        </div>
                        <div class="col-md-6">
                            <input name="page_teaser" value="$page_teaser" class="form-control" />
                            <small>Page Teaser</small>
                            <br /><br />
                            <textarea name="page_text1" class="form-control" rows="4">$page_text1</textarea>
                            <small>Page Text 1</small>
                            <br /><br />
                            <textarea name="page_text2" class="form-control" rows="4">$page_text2</textarea>
                            <small>Page Text 2</small>
                            <br /><br />
                            <textarea name="page_text_details" class="form-control" rows="4">$page_text_details</textarea>
                            <small>Page Text Details</small>
                            <br /><br />
                        </div>
                        <div class="col-md-12">
                            <hr />
                            <button type="submit" class="btn btn-success">Save</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
