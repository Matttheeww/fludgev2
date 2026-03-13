<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">New list</li>

    <li class="breadcrumb-menu d-md-down-none">
        <div class="btn-group" role="group" aria-label="Button group">
            <a class="btn" href="/ase/news/write">
                <i class="fa fa-plus"></i> New(s) Article
            </a>
        </div>
    </li>
</ol>
<div class="container-fluid">
    <div class="card">
        <div class="card-body" style="overflow-x: scroll">
            <h2>News Articles</h2>
            <hr />
            <table id="table" class="table table-striped table-bordered" width="100%" cellspacing="0">
                <thead>
                <tr>
                    <th width="1px;">ID</th>
                    <th>Name</th>
                    <th>Author</th>
                    <th>Date</th>
                    <th>Options</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM cms_news");
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                     <tr>
                        <td>'.$SQL1R->id.'</td>
                        <td>'.$SQL1R->title.'</td>
                        <td>'.Users::Id2Name($SQL1R->author).'</td>
                        <td>'.$SQL1R->date.'</td>
                        <td>
                            <a href="/ase/news/edit/'.$SQL1R->id.'" class="btn btn-sm btn-success">
                                <i class="fa fa-pencil-alt"></i> Edit
                            </a>
                        </td>
                    </tr>
                    ';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>

</div>
