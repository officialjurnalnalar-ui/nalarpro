{**
 * plugins/themes/nalarpro/templates/frontend/objects/issue_toc.tpl
 *
 * Copyright (c) 2024 Nalarpro
 * Distributed under the GNU GPL v3. For full terms see LICENSE file.
 *
 * Issue table of contents display
 *}
{include file="frontend/components/header.tpl"}

<main class="main_container">
	<div class="container page_container">
		<div class="main_content">
			{* Issue Header *}
			<article class="issue_page">
				<header class="issue_header_main">
					<h1>
						{$issue->getLocalizedTitle()|escape}
					</h1>
					<div class="issue_meta_main">
						<p>
							<strong>{translate key="issue.volume"}:</strong> {$issue->getVolume()|escape}
							{if $issue->getNumber()}
								| <strong>{translate key="issue.issue"}:</strong> {$issue->getNumber()|escape}
							{/if}
							{if $issue->getYear()}
								| <strong>{translate key="issue.year"}:</strong> {$issue->getYear()|escape}
							{/if}
						</p>
						{if $issue->getPublished()}
							<p>
								<strong>{translate key="issue.published"}:</strong> {$issue->getPublished()|date_format:"$dateFormatLong"}
							</p>
						{/if}
					</div>
				</header>

				{* Issue Description *}
				{if $issue->getLocalizedDescription()}
					<div class="issue_description_main">
						{$issue->getLocalizedDescription()}
					</div>
				{/if}

				{* Issue Cover *}
				{if $issue->getLocalizedCover()}
					<div class="issue_cover">
						<img src="{$issue->getLocalizedCover()|escape}" alt="{$issue->getLocalizedTitle()|escape}" />
					</div>
				{/if}

				{* Table of Contents *}
				{if $sections}
					<div class="issue_toc">
						{foreach from=$sections item=section}
							<section class="toc_section">
								<h2 class="section_title">
									{$section->getLocalizedTitle()|escape}
								</h2>

								{if $section->getLocalizedDescription()}
									<div class="section_description">
										{$section->getLocalizedDescription()}
									</div>
								{/if}

								{if $section->articles}
									<ul class="article_list">
										{foreach from=$section->articles item=article}
											<li class="article_toc_item">
												<article>
													{* Article Title *}
													<h3 class="article_title">
														<a href="{url page="article" op="view" path=$article->getId()}">
															{$article->getLocalizedTitle()|escape}
														</a>
													</h3>

													{* Authors *}
													{if $article->getAuthorString()}
														<div class="article_authors">
															{$article->getAuthorString()|escape}
														</div>
													{/if}

													{* Abstract Preview *}
													{if $article->getLocalizedAbstract()}
														<details class="article_abstract_container">
															<summary>{translate key="article.abstract"}</summary>
															<div class="article_abstract">
																{$article->getLocalizedAbstract()|truncate:300}
															</div>
														</details>
													{/if}

													{* Article Meta *}
													<div class="article_meta">
														{if $article->getPages()}
															<span class="meta_item">
																{translate key="plugins.themes.nalarpro.article.pages"}: {$article->getPages()|escape}
															</span>
														{/if}
														{if $article->getDOI()}
															<span class="meta_item">
																{translate key="plugins.themes.nalarpro.article.doi"}: 
																<a href="https://doi.org/{$article->getDOI()|escape}" target="_blank">
																	{$article->getDOI()|escape}
																</a>
															</span>
														{/if}
													</div>

													{* Galleys (PDF, HTML, etc) *}
													{if $article->getGalleys()}
														<div class="article_galleys">
															{foreach from=$article->getGalleys() item=galley}
																<a href="{url page="article" op="view" path=$article->getId() galleyId=$galley->getId()}" class="galley_link">
																	{if $galley->getLabel()}
																		{$galley->getLabel()|escape}
																	{else}
																		{translate key="article.view"}
																	{/if}
																</a>
															{/foreach}
														</div>
													{/if}

													{* View Full Article *}
													<div class="article_actions">
														<a href="{url page="article" op="view" path=$article->getId()}" class="button">
															{translate key="article.view"}
														</a>
													</div>
												</article>
											</li>
										{/foreach}
									</ul>
								{else}
									<p class="no_articles">{translate key="section.noArticles"}</p>
								{/if}
							</section>
						{/foreach}
					</div>
				{else}
					<div class="alert info">
						{translate key="issue.noArticles"}
					</div>
				{/if}
			</article>
		</div>

		{* Sidebar *}
		<aside class="sidebar">
			{* Issue Navigation *}
			<div class="sidebar_box">
				<h3>{translate key="issue.navigation"}</h3>
				{if $prevIssue}
					<a href="{url page="issue" op="view" path=$prevIssue->getBestId()}" class="button secondary">
						← {translate key="common.previous"}
					</a>
				{/if}
				{if $nextIssue}
					<a href="{url page="issue" op="view" path=$nextIssue->getBestId()}" class="button secondary">
						{translate key="common.next"} →
					</a>
				{/if}
			</div>

			{* Search *}
			<div class="sidebar_box">
				<h3>{translate key="plugins.themes.nalarpro.sidebar.search"}</h3>
				<form method="post" action="{url page="search"}" class="search_form">
					<input type="text" name="q" placeholder="{translate key="common.search"}..." />
					<button type="submit">{translate key="common.search"}</button>
				</form>
			</div>

			{* Browse *}
			<div class="sidebar_box">
				<h3>{translate key="plugins.themes.nalarpro.sidebar.browse"}</h3>
				<ul>
					<li><a href="{url page="index"}">{translate key="plugins.themes.nalarpro.nav.home"}</a></li>
					<li><a href="{url page="issue" op="archive"}">{translate key="plugins.themes.nalarpro.sidebar.archives"}</a></li>
					<li><a href="{url page="about"}">{translate key="common.about"}</a></li>
				</ul>
			</div>
		</aside>
	</div>
</main>

{include file="frontend/components/footer.tpl"}
