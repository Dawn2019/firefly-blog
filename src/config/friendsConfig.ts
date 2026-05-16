import type { FriendLink, FriendsPageConfig } from "../types/config";

// 可以在src/content/spec/friends.md中编写友链页面下方的自定义内容

// 友链页面配置
export const friendsPageConfig: FriendsPageConfig = {
	// 页面标题，如果留空则使用 i18n 中的翻译
	title: "",

	// 页面描述文本，如果留空则使用 i18n 中的翻译
	description: "",

	// 是否显示底部自定义内容（friends.mdx 中的内容）
	showCustomContent: true,

	// 是否显示评论区，需要先在commentConfig.ts启用评论系统
	showComment: false,

	// 是否开启随机排序配置，如果开启，就会忽略权重，构建时进行一次随机排序
	randomizeSort: false,
};

// 友链配置
export const friendsConfig: FriendLink[] = [
	{
		title: "Firefly 主题",
		imgurl: "https://github.com/CuteLeaf.png",
		desc: "基于 Astro 的博客主题（本站点使用）。",
		siteurl: "https://github.com/CuteLeaf/Firefly",
		tags: ["主题"],
		weight: 10,
		enabled: true,
	},
	{
		title: "Astro",
		imgurl: "https://avatars.githubusercontent.com/u/107187512?v=4&s=128",
		desc: "内容驱动的 Web 框架，适合文档与博客。",
		siteurl: "https://astro.build",
		tags: ["框架"],
		weight: 9,
		enabled: true,
	},
	{
		title: "Firefly 文档站",
		imgurl: "https://docs-firefly.cuteleaf.cn/logo.png",
		desc: "主题配置与扩展说明。",
		siteurl: "https://docs-firefly.cuteleaf.cn",
		tags: ["文档"],
		weight: 8,
		enabled: true,
	},
];

// 获取启用的友链并进行排序
export const getEnabledFriends = (): FriendLink[] => {
	const friends = friendsConfig.filter((friend) => friend.enabled);

	if (friendsPageConfig.randomizeSort) {
		return friends.sort(() => Math.random() - 0.5);
	}

	return friends.sort((a, b) => b.weight - a.weight);
};
