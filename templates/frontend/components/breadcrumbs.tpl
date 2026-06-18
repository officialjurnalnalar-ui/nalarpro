{**
 * plugins/themes/nalarpro/templates/frontend/components/breadcrumbs.tpl
 *
 * Copyright (c) 2024 Nalarpro
 * Distributed under the GNU GPL v3. For full terms see LICENSE file.
 *
 * Breadcrumb navigation component
 *}
{if $breadcrumbs}
	<nav class="breadcrumb" role="navigation" aria-label="Breadcrumb">
		<ol itemscope itemtype="https://schema.org/BreadcrumbList">
			{foreach from=$breadcrumbs item=breadcrumb name="breadcrumbs"}
				{assign var="position" value=$smarty.foreach.breadcrumbs.iteration}
				<li itemprop="itemListElement" itemscope itemtype="https://schema.org/ListItem">
					{if $smarty.foreach.breadcrumbs.last}
						<span itemprop="name" aria-current="page">
							{$breadcrumb['name']|escape}
						</span>
					{else}
						<a href="{$breadcrumb['url']}" itemprop="item">
							<span itemprop="name">{$breadcrumb['name']|escape}</span>
						</a>
					{/if}
					<meta itemprop="position" content="{$position}" />
				</li>
				{if !$smarty.foreach.breadcrumbs.last}
					<li class="separator">›</li>
				{/if}
			{/foreach}
		</ol>
	</nav>
{/if}
