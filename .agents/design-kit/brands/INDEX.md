# 品牌设计规范库（134 个）

来源：[VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md)（MIT，143,640 星，2026-12-21 查询，提交 `990a5dc`）。每个文件是对一个真实品牌网站的设计分析，格式就是 Zero Ship 用的 `DESIGN.md`：开头是色板、字体、圆角、间距的数值，后面是版式、组件、该做和不该做。

## 怎么用

- 学员说「想要像 ×× 那样」「高级一点」「温暖一点」时，先在下面「按感觉找」里挑 2–3 个候选，读对应文件的开头描述和 `Do's and Don'ts`，再用到 `ship-style` 的风格方向里。
- **借气质，不抄品牌**：可以学它的配色关系、字号对比、留白节奏、组件手感；不能用它的品牌名、Logo、专有字体和原文案。专有字体（如 Linear Display、SF Pro）换成可免费商用的近似字体。
- 色值要按学员的业务重新推导，再用 `ship-polish/scripts/check-contrast.mjs` 验对比度。
- 想看某个品牌的原网站，直接打开它的官网对照；不需要联网也能读这里的文件。

## 按感觉找（Zero Ship 维护者按各文件描述归类）

| 学员常说的感觉 | 可以先看 |
|---|---|
| 干净、高级、留白多（白底） | `apple` `notion` `vercel` `stripe` `openai` `ramp` `cal` `sketch` `svelte` |
| 温暖、亲和、像纸一样（米白底） | `anthropic` `claude` `intercom` `oura` `replit` `lovable` `netlify` `todoist` `cursor` |
| 深色、科技感、像专业工具 | `linear.app` `framer` `raycast` `vite` `clickhouse` `resend` `x.ai` `nuxt` `warp` |
| 大图、大片感、奢华 | `apple` `dji` `tesla` `bugatti` `ferrari` `lamborghini` `ysl` `bmw-m` |
| 像杂志、有文化感 | `theverge` `wired` `mckinsey` `mastercard` `anthropic` `aljazeera` |
| 活泼、有色彩、有趣 | `clay` `figma` `jobright` `monday` `miro` `gamma` `basecamp` `mistral.ai` |
| 可信赖、像银行 / 金融 | `stripe` `wise` `revolut` `coinbase` `chase` `paypal` `mercury` `nerdwallet` |
| 生活服务、零售、预订 | `airbnb` `starbucks` `nike` `uber` `shopify` `squareup` `spotify` `pinterest` |
| 极简、几乎只有黑白 | `ysl` `paypal` `threads` `v0` `character` `planetscale` |

## 全部 134 个

| 文件 | 主色 | 底色 | 原文描述（节选） |
|---|---|---|---|
| `1win.md` | #00b24b | #141415 | An analysis of 1win's design language — a near-black crypto casino and sportsbook built on Inter at heavy weights, where a vivid green action… |
| `airbnb.md` | #ff385c | #ffffff | A warm, generous consumer marketplace anchored on a clean white canvas and Airbnb Rausch (#ff385c), the single brand voltage that carries every… |
| `airtable.md` | #181d26 | #ffffff | A sober, editorial workflow-software interface anchored on white canvas and dark-ink type, where brand voltage comes from full-bleed signature… |
| `algolia.md` | #1e59ff | #f6f6f6 | An analysis of Algolia's design language — a midnight-navy enterprise SaaS system that alternates deep #000033 bands with pale grey content… |
| `aljazeera.md` | #fa9000 | #ffffff | An analysis of Al Jazeera's design language — a hard-news editorial system built on flat white paper and dense Roboto headline stacks, signed by… |
| `anthropic.md` | #141413 | #faf9f5 | An analysis of Anthropic's design language — a quiet, editorial research-lab site on warm ivory paper, where a sans-bold lead phrase runs straight… |
| `apple.md` | #0066cc | #ffffff | A photography-first interface that turns marketing into a museum gallery. Edge-to-edge product tiles alternate light and dark canvases, framed by… |
| `arc.md` | #0b0b0b | #ffffff | An analysis of Arc's design language — a single-page farewell letter that opens on a near-black band of handwritten signatures, tears along a… |
| `basecamp.md` | #2377d2 | #f5faf6 | An analysis of Basecamp's design language — a plain-spoken, document-like marketing system built on a rotating pastel canvas, a single blue action… |
| `binance.md` | #fcd535 | #ffffff | A confident financial-platform interface anchored on a deep near-black canvas, where Binance's iconic yellow (#FCD535) carries every primary CTA,… |
| `bitbucket.md` | #1868db | #ffffff | An analysis of Bitbucket's design language — Atlassian's code-hosting product told on a bright white canvas in one saturated blue, with… |
| `bmw.md` | #1c69d4 | #ffffff | BMW's corporate site — distinct from BMW M's motorsport-bombastic variant, this is a measured and settled corporate-automotive interface. On a… |
| `bmw-m.md` | #ffffff | #000000 | A motorsport-engineering interface anchored on a near-black canvas with white BMW Type Next Latin display headlines in confident UPPERCASE. The… |
| `bugatti.md` | #ffffff | #000000 | An austere luxury-automotive interface that uses near-pure black canvas, white uppercase letterspaced display, and full-bleed automotive… |
| `cal.md` | #111111 | #ffffff | A clean, calendar-software-first interface anchored on white canvas with black primary CTAs and custom Cal Sans display typography. The system… |
| `character.md` | #202024 | #f4f4f5 | An analysis of Character.AI's design language — a quiet zinc-grey product shell where a single near-black pill carries every call to action, a… |
| `chase.md` | #0060f0 | #ffffff | An inspired interpretation of Chase's design language — a high-trust consumer-banking system built on a single saturated Chase Blue, a… |
| `circleci.md` | #00db75 | #f4f6f9 | An analysis of CircleCI's design language — a cool-grey developer-platform system that alternates pale #f4f6f9 bands with deep navy panels, sets… |
| `claude.md` | #cc785c | #faf9f5 | A warm-canvas editorial interface for Anthropic's Claude product. The system anchors on a tinted cream canvas with serif display headlines, warm… |
| `clay.md` | #0a0a0a | #fffaf0 | A vibrant claymation-meets-data interface for Clay.com (GTM data-orchestration platform). Anchors on white canvas with dark-navy primary CTAs,… |
| `clickhouse.md` | #faff69 | #0a0a0a | A high-performance database interface anchored on near-pure black canvas with electric yellow as the brand voltage. White typography in confident… |
| `cohere.md` | #17171c | #ffffff | Cohere's 2026 web system is a controlled enterprise AI interface built from stark white editorial space, deep green-black product bands, soft… |
| `coinbase.md` | #0052ff | #ffffff | An institutional-grade crypto exchange whose marketing surfaces read like a quietly-confident financial-services brand. The base canvas is pure… |
| `composio.md` | #0007cd | #0f0f0f | A developer-tools brand for AI-agent tool integration whose marketing surfaces lean into a dark, technical aesthetic with a single… |
| `cursor.md` | #f54e00 | #f7f7f4 | An AI-first code editor whose marketing site reads like a quietly-confident developer-tools brand with a warm-cream editorial canvas (`#f7f7f4`)… |
| `databricks.md` | #eb1600 | #ffffff | An analysis of Databricks's design language — an enterprise data platform site that alternates white and warm-stone bands with deep navy-teal… |
| `deepseek.md` | #4176e6 | #f9f8f8 | An analysis of DeepSeek's design language — a quiet research-lab front door built around one glass prompt box floating in a pale blue sky, thin… |
| `dell-1996.md` | #e91d2a | #ffffff | An inspired interpretation of Dell.com's 1996 design language — a catalog-era enterprise web design built around a literal black page frame, vivid… |
| `deloitte.md` | #007cb0 | #ffffff | An inspired interpretation of Deloitte's design language — a conservative global-consultancy system built on charcoal navigation, photographic… |
| `dji.md` | #0070d5 | #ffffff | An analysis of DJI's design language — a product-photography showroom for drones and cameras, where full-bleed studio renders sit in square,… |
| `docker.md` | #475bff | #fffdfa | An analysis of Docker's design language — a warm off-white developer site that alternates near-black and electric-blue bands with rounded 48px… |
| `dribbble.md` | #0d0c22 | #ffffff | An analysis of Dribbble's design language — a white, gallery-first marketplace set in Mona Sans, where near-black ink pills carry every action, a… |
| `elevenlabs.md` | #292524 | #f5f5f5 | A voice-AI brand whose marketing surfaces read like a quietly editorial print magazine. The base canvas is off-white (`#f5f5f5`) holding warm… |
| `expo.md` | #000000 | #ffffff | A React Native developer-platform whose marketing site reads like a quietly-confident infrastructure brand. The base canvas is pure white with a… |
| `ferrari.md` | #da291c | #181818 | A luxury-automotive brand whose marketing surfaces read as cinematic editorial. The base canvas is **near-black** (`#181818`) holding pure white… |
| `figma.md` | #000000 | #ffffff | A confident black-and-white editorial frame interrupted by oversized, hand-cut pastel color blocks. The marketing canvas is rigorously monochrome… |
| `framer.md` | #ffffff | #090909 | A confident dark-canvas builder marketing site that treats the page like a working artboard — pure black surfaces, white display type set in GT… |
| `gamma.md` | #0540ad | #002253 | An analysis of Gamma's design language — a dreamlike presentation-tool brand that travels from a starry navy night through bright sky gradients to… |
| `gemini.md` | #9dd2ff | #faf9f9 | An analysis of Gemini's design language — a signed-out AI chat shell on warm off-white, where a white left rail, one floating white prompt pill… |
| `ghost.md` | #15171a | #ffffff | An analysis of Ghost's design language — a confident open-source publishing brand set in bold Inter, moving through white, slate, navy and… |
| `gitbook.md` | #1c1917 | #ffffff | An analysis of GitBook's design language — a bright, paper-white documentation brand where warm near-black pill buttons do the work, a single hot… |
| `github.md` | #08872b | #ffffff | An analysis of GitHub's design language — a graph-paper marketing site that frames every page in hairline grid columns, switches between a white… |
| `gitlab.md` | #18171d | #fcfbfc | An analysis of GitLab's design language — a square-cornered, near-black and off-white enterprise system that alternates graphite bands with… |
| `hashicorp.md` | #000000 | #000000 | An enterprise-infrastructure marketing canvas built around a near-black ground (#000000) and a system of per-product accent colors — Terraform… |
| `hp.md` | #024ad8 | #ffffff | An inspired interpretation of HP's design language — a white-paper enterprise-consumer system anchored by HP Electric Blue (`#024ad8`) as the lone… |
| `huggingface.md` | #000000 | #ffffff | An analysis of Hugging Face's design language — a white, developer-dense hub built from Tailwind grays, where black pill and rounded-rectangle… |
| `ibm.md` | #0f62fe | #ffffff | An enterprise-marketing canvas faithful to Carbon Design System: white surfaces, charcoal type, IBM Blue (#0f62fe) as the single confident accent,… |
| `intercom.md` | #111111 | #f5f1ec | An editorial customer-service marketing canvas built around a soft cream-white ground, charcoal type set in Saans (Intercom's proprietary… |
| `jenkins.md` | #006cf6 | #ffffff | An analysis of Jenkins's design language — a plain, document-first open-source site on white, framed by a charcoal top bar and a saturated… |
| `jobright.md` | #00f0a0 | #ffffff | An analysis of Jobright's design language — an AI job-hunting platform built on an energetic spring-mint green against black and white, with… |
| `kraken.md` | — | — | Kraken's website is a clean, trustworthy crypto exchange that uses purple as its commanding brand color. The design operates on white backgrounds… |
| `lamborghini.md` | — | — | Lamborghini's website is a cathedral of darkness — a digital stage where jet-black surfaces stretch infinitely and every element emerges from the… |
| `langchain.md` | #e5f4ff | #030710 | An analysis of LangChain's design language — a near-black engineering site lit in pale ice blue, where ultra-light TWK Lausanne headlines meet a… |
| `linear.app.md` | #5e6ad2 | #010102 | A near-black product-focused marketing canvas built around #010102 (the deepest dark surface of any tool in this collection), light gray text… |
| `loom.md` | #1868db | #ffffff | An analysis of Loom's design language — a friendly, video-first SaaS system built on crisp white paper, a single confident cobalt blue, and… |
| `lovable.md` | — | — | Lovable's website radiates warmth through restraint. The entire page sits on a creamy, parchment-toned background (`#f7f4ed`) that immediately… |
| `mastercard.md` | — | — | Mastercard's experience reads like a warm, editorial magazine built from soft stone and signal orange. The canvas is a muted putty-cream… |
| `mckinsey.md` | #2251ff | #ffffff | An analysis of McKinsey & Company's design language — a flagship consulting brand built on a stark editorial foundation of light-weight oversized… |
| `mercury.md` | #5266eb | #fbfcfd | An analysis of Mercury's design language — a fintech system that moves between a deep ink-violet night world on the homepage and a pale,… |
| `meta.md` | #0064e0 | #ffffff | Meta's design system spans hardware commerce (Quest VR, Ray-Ban Meta AI glasses) and brand surfaces with a confident product-merchandising voice.… |
| `midjourney.md` | #f2330d | #06051d | An analysis of Midjourney's design language — a two-faced system: a midnight-indigo landing page set in JetBrains Mono under a warped ASCII-art… |
| `minimax.md` | #0a0a0a | #ffffff | MiniMax presents itself as a premium AI infrastructure brand through a striking duality — bold black-pill CTAs and stark white canvas for… |
| `mintlify.md` | #0a0a0a | #ffffff | Mintlify presents documentation infrastructure with a dual-mode aesthetic — atmospheric sky-gradient marketing heroes (cloud illustration… |
| `miro.md` | #1c1c1e | #ffffff | Miro presents itself as the AI-powered visual workspace through a confident, almost playful brand voice — anchored by its signature canary yellow… |
| `mistral.ai.md` | #fa520f | #ffffff | Mistral AI brands itself with a singular signature — atmospheric sunset gradients (mustard, orange, deep red) layered over photography of… |
| `mixpanel.md` | #1f2023 | #fafafa | An analysis of Mixpanel's design language — a pale, hairline-ruled analytics brand set in Garnett, with graphite and soft-grey pill buttons,… |
| `monday.md` | #6161ff | #ffffff | An inspired interpretation of monday.com's design language — a bright, status-driven Work OS aesthetic that pairs heavy Poppins display type and… |
| `mongodb.md` | #00ed64 | #ffffff | MongoDB carries a strong dual-mode visual identity — dark deep-teal hero bands with bright MongoDB green ({colors.brand-green}) CTAs paired with… |
| `mydealz.md` | #30a83c | #f3f5f7 | An analysis of mydealz's design language — a high-density German deals-community system built on a confident brand green, where a stacked… |
| `nerdwallet.md` | #008254 | #ffffff | An analysis of NerdWallet's design language — a personal-finance comparison platform built almost entirely from one deep green and a ladder of… |
| `netlify.md` | #01d4e5 | #f7f6f4 | An analysis of Netlify's design language — a warm off-white canvas of large rounded white stages, near-black Systemia headlines set tight, one… |
| `nike.md` | #111111 | #ffffff | / |
| `nintendo-2001.md` | #e60012 | #7a8aba | An analysis of Nintendo.com's 2001 design language — a brushed-periwinkle "console chrome" interface where every panel is a beveled metal plate,… |
| `notion.md` | #5645d4 | #ffffff | Notion presents itself as the all-in-one workspace through a confident, illustration-rich brand voice — anchored by a deep navy hero band… |
| `nuxt.md` | #00dc82 | #0a0a0a | An analysis of Nuxt's design language — a dark-native developer site on near-black neutrals, where Outfit display headlines, a single mint-green… |
| `nvidia.md` | #76b900 | #ffffff | / |
| `ollama.md` | #000000 | #ffffff | / |
| `openai.md` | #000000 | #ffffff | An editorial, library-like marketing system anchored on a near-monochrome stage — black ink, paper white, and a single soft-gray utility surface —… |
| `opencode.ai.md` | #201d1d | #fdfcfc | / |
| `oracle.md` | #312d2a | #ffffff | An analysis of Oracle's design language — an enterprise system built on a warm neutral ladder rather than a colour palette. Six numbered greys… |
| `oura.md` | #2a72de | #f7f1e8 | An analysis of Oura's design language — a warm-paper wellness system that pairs a high-contrast Editorial serif with a quiet grotesque sans, wraps… |
| `palantir.md` | #1e2124 | #ffffff | Palantir is enterprise software for governments, defense organizations, and industrial operators that ship software with consequence. The visual… |
| `paypal.md` | #000000 | #ffffff | An analysis of PayPal's design language — a monochrome-first marketing system where black ink and white canvas carry colossal PayPal Pro headlines… |
| `perplexity.md` | #252525 | #fbfbfb | An analysis of Perplexity's design language — a near-white answer engine run from a quiet left rail, where a deep teal-navy ink replaces black,… |
| `pinterest.md` | #e60023 | #ffffff | / |
| `planetscale.md` | #f35815 | #fafafa | An analysis of PlanetScale's design language — a database site typeset like a plain-text manual, with one 16px monospace size on off-white,… |
| `playstation.md` | #0070d1 | #ffffff | / |
| `posthog.md` | #f7a501 | #eeefe9 | / |
| `prisma.md` | #000000 | #ffffff | An analysis of Prisma's design language — a bright white developer-platform site built from soft-cornered white cards on a paper-grain canvas,… |
| `ramp.md` | #e4f222 | #ffffff | An analysis of Ramp's design language — a quiet, near-monochrome finance system on white and warm stone surfaces, set entirely in one… |
| `raycast.md` | #ffffff | #07080a | / |
| `renault.md` | #ffed00 | #ffffff | / |
| `replicate.md` | #ea2804 | #f9f7f3 | / |
| `replit.md` | #ff3c00 | #faf6f1 | An analysis of Replit's design language — a warm creation-tool brand set in tightly tracked Replit Diatype on cream, with a glowing prompt box,… |
| `resend.md` | #fcfdff | #000000 | / |
| `retool.md` | #e9ebdf | #151515 | An analysis of Retool's design language — a warm charcoal-and-bone site with light Saans headlines, Px Grotesk labels, bone pill buttons, hairline… |
| `revolut.md` | #494fdf | #ffffff | / |
| `runwayml.md` | — | — | Runway's interface is a cinematic reel brought to life as a website — a dark, editorial, film-production-grade design where full-bleed photography… |
| `sanity.md` | — | — | Sanity's website is a developer-content platform rendered as a nocturnal command center -- dark, precise, and deeply structured. The entire… |
| `sap.md` | #0057d2 | #ffffff | An analysis of SAP's design language — an enterprise system that keeps almost everything on white and spends its structure on two greys and one… |
| `sentry.md` | #150f23 | #1f1633 | An inspired interpretation of Sentri's design language — a developer-tools brand built on a deep purple-violet midnight canvas, electric lime… |
| `shopify.md` | #000000 | #000000 | An inspired interpretation of Shopifi's design language — a cinematic commerce platform that runs two parallel design tracks. The marketing-hero… |
| `sketch.md` | #151515 | #f5f5f5 | An analysis of Sketch's design language — a calm, designer-first Mac brand that sets Reckless serif headlines over Inter on soft grey canvases,… |
| `slack.md` | #4a154b | #ffffff | An inspired interpretation of Slacc's design language — a workplace messaging brand built on a deep aubergine primary, with cream-lavender hero… |
| `snowflake.md` | #249edc | #ffffff | An analysis of Snowflake's design language — a bright enterprise site on white and cool-grey bands, where one sky blue carries every primary… |
| `spacex.md` | #000000 | #000000 | An inspired interpretation of Spasex's design language — a mission-oriented aerospace brand built on pure black canvas, full-bleed photographic… |
| `spotify.md` | — | — | Spotify's web interface is a dark, immersive music player that wraps listeners in a near-black cocoon (`#121212`, `#181818`, `#1f1f1f`) where… |
| `squareup.md` | #006aff | #ffffff | An inspired interpretation of Square's design language — a humanistic commerce platform that pairs a custom high-contrast display serif with… |
| `starbucks.md` | — | — | Starbucks' design system is a **warm, confident retail flagship** wearing the green of their storefront apron across every surface. The canvas… |
| `storybook.md` | #029cfd | #ffffff | An analysis of Storybook's design language — a developer-tool site that opens on a midnight-navy home page lit by pink, orange and blue glows,… |
| `stripe.md` | #533afd | #ffffff | An inspired interpretation of Stripi's design language — a financial-infrastructure brand built on a deep navy ink, an electric indigo primary,… |
| `suno.md` | #f7f4ef | #101012 | An analysis of Suno's design language — a dark, listening-room interface where ivory pill buttons and a light Editorial New serif sit on… |
| `supabase.md` | #3ecf8e | #ffffff | An inspired interpretation of Supabaze's design language — an open-source database platform built on a clean white-and-near-black system with a… |
| `superhuman.md` | #1b1938 | #ffffff | An inspired interpretation of Superhumon's design language — a fast-email productivity brand split between an editorial dark hero (deep indigo… |
| `svelte.md` | #d43008 | #ffffff | An analysis of Svelte's design language — a quiet, editorial framework site on near-white paper, where DM Serif Display headlines and Georgia… |
| `tailwindcss.md` | #000000 | #ffffff | An analysis of Tailwind CSS's design language — a white drafting sheet ruled with almost invisible lines, huge tightly tracked Inter headlines,… |
| `tesla.md` | — | — | Tesla's website is an exercise in radical subtraction — a digital showroom where the product is everything and the interface is almost nothing.… |
| `theverge.md` | — | — | The Verge's 2024 redesign feels like somebody wired a Condé Nast magazine to a chiptune soundboard. The canvas is almost-black (`#131313`), the… |
| `threads.md` | #000000 | #ffffff | An analysis of Threads's design language — a monochrome, content-first social shell set in the platform system face on white, where a black… |
| `todoist.md` | #e34432 | #fefdfc | An analysis of Todoist's design language — a calm, warm productivity brand on an off-white page, with Graphik semibold headlines, Inter copy, a… |
| `together.ai.md` | #000000 | #ffffff | An inspired interpretation of Together AI's design language — an AI infrastructure platform whose surface alternates between near-black hero bands… |
| `uber.md` | #000000 | #ffffff | An inspired interpretation of Uber's design language — a transportation-and-delivery super-app brand whose web surface is a black-and-white duet,… |
| `v0.md` | #171717 | #fafafa | An analysis of v0's design language — a near-monochrome product site on an off-white canvas, where a single prompt box carries the home page,… |
| `vercel.md` | #171717 | #ffffff | An inspired interpretation of Vercel's design language — a developer-platform brand whose surface is a stark black-and-ink duet on near-white… |
| `vite.md` | #6b1eb9 | #16171d | An analysis of Vite's design language — a dark, ruled marketing page where a near-black canvas is sliced into hairline-framed cells, a grainy… |
| `vodafone.md` | #e60000 | #ffffff | An inspired interpretation of Vodafone's design language — a telecom super-brand whose web surface alternates between editorial photography hero… |
| `voltagent.md` | #00d992 | #101010 | An inspired interpretation of Voltagent's design language — a developer-focused AI agent engineering platform whose surface is an unrelenting… |
| `warp.md` | #f7f5f0 | #2b2622 | An inspired interpretation of Warp's design language — an agentic terminal-and-development-environment brand whose surface is a warm near-charcoal… |
| `webflow.md` | #080808 | #ffffff | An inspired interpretation of Webflow's design language — a visual web development platform whose surface contrasts a deep near-black `#080808`… |
| `wired.md` | #000000 | #ffffff | An inspired interpretation of Wired's design language — a flagship technology-magazine brand whose surface is a strict editorial duet of stark… |
| `wise.md` | #9fe870 | #ffffff | An inspired interpretation of Wise's design language — a global money-transfer brand whose surface combines an unusually heavy near-black display… |
| `x.ai.md` | #ffffff | #0a0a0a | An inspired interpretation of xAI's design language — Elon Musk's frontier-AI company whose web surface is a strict near-black canvas broken only… |
| `ysl.md` | #000000 | #ffffff | An analysis of Saint Laurent's design language — a severe black-on-white luxury storefront where the interface all but disappears behind… |
| `zapier.md` | #ff4f00 | #fffefb | An inspired interpretation of Zapier's design language — a workflow-automation platform whose surface combines warm-cream neutrals (`#fffefb`… |
