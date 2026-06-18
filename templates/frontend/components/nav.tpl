{**
 * plugins/themes/nalarpro/templates/frontend/components/nav.tpl
 *
 * Copyright (c) 2024 Nalarpro
 * Distributed under the GNU GPL v3. For full terms see LICENSE file.
 *
 * Navigation menu component
 *}
<nav class="pkp_navigation_primary" role="navigation" aria-label="Main navigation">
	<div class="container">
		<ul>
			<li class="nav_item">
				<a href="{url page="index"}" class="nav_link">
					{translate key="plugins.themes.nalarpro.nav.home"}
				</a>
			</li>
			<li class="nav_item">
				<a href="{url page="issue" op="archive"}" class="nav_link">
					{translate key="plugins.themes.nalarpro.nav.browse"}
				</a>
			</li>
			<li class="nav_item">
				<a href="{url page="search"}" class="nav_link">
					{translate key="plugins.themes.nalarpro.nav.search"}
				</a>
			</li>
			<li class="nav_item">
				<a href="{url page="about"}" class="nav_link">
					{translate key="plugins.themes.nalarpro.nav.about"}
				</a>
			</li>
			<li class="nav_item">
				<a href="{url page="contact"}" class="nav_link">
					{translate key="plugins.themes.nalarpro.nav.contact"}
				</a>
			</li>
		</ul>
	</div>
</nav>
