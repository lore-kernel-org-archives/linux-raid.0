Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762480;
	b=vVqVs8bq/CrKBPZIOu17FhoFD+tVjvLJlDqzGCYSR5jatMnQKQKR69kBaT4WM3ndhsyG
	 WskH9JTt3ZMhQzIGwC+FZYTNnUHcTQYbcweWEuShk4dWIC6S5kvCWVSgP5LazQTKAWA9Z
	 Qfz1zYALN3lWf6Xb2eoYL1d8gsqao+Hrlgp9KLdAckWleNfrgeRDamBb9tgubUJBZ5jsP
	 CG8Cgu0mNHobZ8+DbpYmcdQxzjlfUhJb4gPO7mBYH1z/RkO7tB6dEtYLRRtUGd+39BDmc
	 TZQbIwY0V01dq8OtX0tmh4A0nwHBjDfNZkJKNFFSwn/yBJtZrOIrHyj+mb0lqaNciXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762480;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Oyhmeuq05kw5j5tbD4vlOvm9NiW+TOUGlDhjEZJYqWU=;
	b=p48oFOrhxBWw8WHnpVA8Mp2XbIEUO+Iiy0ZifXL6YgdJrWxEgF8FGidrqpbWE8ryyzM6
	 zOhMqiwOGjcJaA7EQdj6CPmGNwA+oEN6D27xuHwO/Z2ewOMlQNVYeW4Jcx+V6a0mQ+t53
	 JukMVWWJw8FRVBLL7H932sk6/kNLe0SGkwDPNsFi3pw7NFsouRj+j+azKbN6bhL7HgRcT
	 g5f72mzVRyH1Qnjq1zPgdOqSxkOBdr1W1YhEFK1SuPWIZfHl1NJoOdPAzQSlRKnRZzoWh
	 vfr37EaOfi67M2o+RcX3D960q+QbbJZqs5sKpU2v1WZ2OQIcHtWnN2ax8mVeLmQK7Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ajiIy7hN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.10
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011010.outbound.protection.outlook.com [52.101.70.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD23606A334;
	Tue,  8 Dec 2026 20:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD23606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ajiIy7hN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VElAtqd+/XMDXMw1MoAAaLF4jQXc+MeyHkYueAk8EHuG3IwYswFWC1wL4S7yBg4pPmj0OS5i5VjQyrr0f8yz0+F/RlwBYF3KV2No6jVx+BMEXRYjW9itFQQhK0wkv0JD0UjYOB0Z0BY1OSOzQ63svKOHPeR56GLmQWkXGLb1a1DgBzL4GZxDE8latOJmS5/IeLdpjD8gHS8iC0NUKp+ltvFlOWTuVHhaYIMcG77PsLko511mjhHRyScQSLFkoaot8Qa5t9FtY6ev9w5SIsoQ9oqPfG2KqhcRNTKpC55nUM/iI0oB4i180r6VxMbld5Do/IUk9mF8aQqcf3tneJEDrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oyhmeuq05kw5j5tbD4vlOvm9NiW+TOUGlDhjEZJYqWU=;
 b=Nx7GVv3CsuWlLMlixyHtU2nihgqCgeQxgD3gdPubSQlEc665enT/3IMI5FaEbrNQzOz16z91eWGRfZzO+qMxZKLYlwYQJ8nt8iLHF+CGDpJ2amqry8idgJcjqmjK1BMkwzQIbS71wLNp7TD/QxMbfROajyWaTabri+tuwxD9ediC8G50i7a4xG7Uv1XfvBzKWp8dsxNW3dewleoFbRUvumeHq3lmKuF4d+VVCgOLoefumX8S9CDTFd7x0yWbzR6wryhJ+iedMLdcbVx86VgJyApAgGZwbfQv+o4QkkZPzQFyR9EKxPPPtnUn/0a3sRrVQPkZUws3q+8FOdMb6+oXQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oyhmeuq05kw5j5tbD4vlOvm9NiW+TOUGlDhjEZJYqWU=;
 b=ajiIy7hNwqoQMsIGwz+iWqYknvDI01zTP8wSoc98VkrFmq9NX0DnctmJw9UxnThmL+zafuHqqKVEtDgqqRYkIKS6BaHDchyVTFZOtR00u7+5dTAy17b6dRO0EQThAojaKnulK2VP1ZdnUodufwBS+RCrbrFEFChv064SujQvMk5SBYWaNXZnv9rCSteoa4HiSaIxbG9gXTkgrcOhKRD5heObefI9ye4AGHs3SHwV4rgIfYqfnbwfSi/+CrRylLvMv40vPzp+N6sHgu5Jr+KeVaTJ33sI+yuEecdcdTA8L4OOhR5zECBZ4n/X9CYL/SsQHiAM+2gauVjkUdq/9KVsDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8612.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:41:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:41:16 +0000
From: Frank.Li@oss.nxp.com
Subject: [PATCH v2 0/4] async_tx/md: Remove async_tx framework
Date: Tue, 08 Dec 2026 15:40:49 -0500
Message-Id: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFFrGGsC/3WNwQqDMBAFf0X23JSNErU9+R9FJI1rTcFEEhsi4
 r832nOPA/PmbeDJafJwzzZwFLTX1iTILxmoUZoXMd0nhhzzkiMXTPpVmW6JnaPJBmJFzVWPWPS
 3oYK0mh0NOp7FR/tj/3m+SS1H5jBG7Rfr1vMy8MP7Xw+cIUNRygprQSh5Y+J8VXaCdt/3LwVDB
 +C+AAAA
X-Change-ID: 20261015-asycn_tx_remove-381cd003d9f7
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, Song Liu <song@kernel.org>, 
 Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>, 
 Xiao Ni <xiao@kernel.org>, Dan Williams <djbw@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-raid@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-doc@vger.kernel.org, Anatolij Gustschin <agust@denx.de>, 
 Saeed Bishara <saeed@marvell.com>, Rameshwar Prasad Sahu <rsahu@apm.com>, 
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
 Anup Patel <anup.patel@broadcom.com>, imx@lists.linux.dev, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762471; l=9730;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=igYZMENC9w2NXsj/wNJH6lXLdGdjbjjXDoTWIdA/V0k=;
 b=Y9ovZcBI3W03TIURXzX0i/meaxBYPtSPZIUw25nfNv7t8042gd+9QCTiWENq+qstW6IFLm0is
 CMl010Wv2JiB/c6JNeRAP3ypiedljZbrXj26TEbITclKoUzciRtHdhQ
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH7PR17CA0064.namprd17.prod.outlook.com
 (2603:10b6:510:325::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8612:EE_
X-MS-PublicTrafficType: Email
client-request-id: 46409fc8-f44b-4180-9df6-d83d518fc34a
request-id: 6a52613a-4600-48bb-6c0e-08df556b9b17
X-MS-Office365-Filtering-Correlation-Id: 6a52613a-4600-48bb-6c0e-08df556b9b17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|7416014|11063799006|18002099003|921020|10067099003|56012099006|261022105027099003|261022113327099003|261022075727099003|261026121527099003|261026135527099003|261028144727099003|261021121427099003|261021135927099003|261026140227099003|261026130827099003|261102123227099003|261022115727099003|261021123027099003|261021130227099003|261009223027099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	hdE4y8VtzH2S3MJseMiOFs7wn6gfF163942bOKw48j+Gl8bT+RvVURVEmkPWqfcI4ZhYqHSX0gimLU1pLHbT5tmN494ybosSVy0vcBtV0FyoOCUFgdqlKuyLw1CfSMFwtdM7AX8UWAqDs9etGCdBgV8bnHyWeSB1Len5aFtGd100c1J5Iy/njLvlqiZCS7M3ecxHyuOpfN5cl8vw5Bs5YrjKaW8VjQYMGVuog8mZJgjVYTxmKHjAzagRoGGn4K24668NcIzkEHclG0MR56eDHVID0upRxnY2JQe7w8AtE/IpysSugFOTOCFE11pQGhkwTzbUZHyjP1Weo0kgRzfXlTje2iW7GaQr1cyDwswIHeaGnASvXjObsq9CD3iZV30yH/ZLybt/H3i5pNrNOtA4dSHqnpoYRF/zHv8PbbArDZJoEn6rNAR3O3JxWIRR1DmNwz6+n2wXTW0l0fZszsM2GxSAMJ8qVELr2W22+RR/5RjzB18X48VePvwpUQTjX5UG6L8L2p5Nma06zlFkZxcmcbst/L+tlyDWTiHLUxJvtxzJs9HoyOfMwVdhuaEcCMYkrcM87+X1F8WKcKhv+ePb1Sx8eW89fxz+vVrk6zBbwNoNxDey1ZOYWPBb3Ty5hzrFvB0HwzPMNhpemubSZgjqbjI+SSMVl4Eg7SzglbonQWI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(7416014)(11063799006)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261022113327099003)(261022075727099003)(261026121527099003)(261026135527099003)(261028144727099003)(261021121427099003)(261021135927099003)(261026140227099003)(261026130827099003)(261102123227099003)(261022115727099003)(261021123027099003)(261021130227099003)(261009223027099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZEZ4RFA4QkNhME9aNTFMTHdHallEVzZPRmMwcjlFeWxLcjlqTitpdmJjaWk4?=
 =?utf-8?B?Skxtc08zR0RQVGJXMXBxV1ZEa2lhRHJ4aHNhUlJrMUtpM2Z3Q3ptQ1hiQ1Fr?=
 =?utf-8?B?c1VTcDgxM1hIWFFWUkVodUdBUnY4RjVHTUlpOVBzYXpGZzJvREhFTjVhRmlR?=
 =?utf-8?B?MjdJUU10OTkxR2wzazA4THdNNEpxcmZZekYveklFUU5HdFVaRVdPYlIzc1JI?=
 =?utf-8?B?aUgxUmQ1MXk0SWx6Sk9Wb0NwaTlIbHdqMXNsOWk5aW5SRTNsZjVkQkUyY2lF?=
 =?utf-8?B?VkxUMDVJN0Z5cnZCcHN3RzVIbHFhSXd6S3c4eUowVmlUUW9iaTdOcWNNUWN3?=
 =?utf-8?B?TU5WT0RLRS8xSHNOR3VFN2RFaCs0ZnlnQVVISTBubjZQaGVZZTVncnBKMlJR?=
 =?utf-8?B?c25jS0VnZm1aTnZMeS9KbVlVbUx0WktiWCtxdFNuM0JNSTF2czJ4L2lKZFpo?=
 =?utf-8?B?MjEzZHhGSDBqZm1RTXdPNHAyeHY0Q1F4ekRZSHQ3c2lYTEpvb21lMmFibnMx?=
 =?utf-8?B?eFZCcUNlc1lKd0F1SkpzRHlWaGgxcS9Bekl1dHFIM3FtL2JhYytDQjIwdnZ6?=
 =?utf-8?B?cDBhVHhTMXhGcTBRUERKMWYvS3pFczRkOURtb3FHVUx1SWZsbUM3Z2VMWk1y?=
 =?utf-8?B?VFhkWWhkeFIyZzh2UXZuVW1NVUhMelZHVjlseXIrUlhvUjdOR0g0VVR0ZWg1?=
 =?utf-8?B?a21XckhZUVlQSkkrNmpwYWlXZUh3NHAvUnozNnBpVDVWU09iMnd2NExrWUdk?=
 =?utf-8?B?UTQ2azE4OCtHd3NFeU52bktTR3h3eXVGN3MrLzNNZy9SMU9wYm5NYStOM0Ix?=
 =?utf-8?B?Ym5Eb0tmMk1vNHppMmQ0N1E1MjNCZU1Eb0o0NzNFdXp0U3lYRnFLdXJvTmpP?=
 =?utf-8?B?L3ZERUo3enk3NnJOQzRrMlNNVVVzM1NGaksyWGg5UllSeUE2VlFtVmlQS0NL?=
 =?utf-8?B?aGszaFgxREVaUnJyWkVPL1lQcjNCZzZscmF4MkhxeUhOeWd1dFM3RGVnbUVH?=
 =?utf-8?B?NmRBUGQwdEJ2ekpZSXRYZGl3aStja2RFRzVpbE1RK1dsZzQ1ZUNOUVVEbUZY?=
 =?utf-8?B?NTBhbEhaMSsrYW9hTEFkOHhQTmNkemExRkhwT0dicXowS3NRR01vSGN2ejBU?=
 =?utf-8?B?N2VPdEZYYTNwUlpXNytCdUNmRGo4ZTFORGpWT0ZTbCtKWGFSaExLVmdXL1FU?=
 =?utf-8?B?MWRuVmxsYVcyZHByaUNyZjBQUVk4clhqWUdJdU9iVjExYktjdktEa1JBMURK?=
 =?utf-8?B?c3RuN3UreGd2dUNJTExmOXlHeG1xUTFuS1hTVHVRVXZUOVBnUlNGMnVnSkZS?=
 =?utf-8?B?b1kvcGx3d2l2bjJjem5TNkNCbWdzSGFqNExnWVIwY0tiRWNaM2FwWi9POFVq?=
 =?utf-8?B?UmVKMGhoalV4QkVHM0IzY0VGNWFnTllwUjJkcy8xRUxkVHZBcC92d2twb0U4?=
 =?utf-8?B?THBlMzEzZzZxTjBjNk45Q0RtUmhJWGVVWEhDWnk3Mmh4ajhIWnFkUUZEeUpH?=
 =?utf-8?B?OXVuTlBvTlIyakdaUjU3c2pzK01CYjM2N0diMUhLQXVYSnF3dW01ODRJSDdl?=
 =?utf-8?B?RVBlUkQyNkY4Qm9JMFNWbERoblpsbURuWGxSODMxVko2cXlSL2Y5MFA3QVVC?=
 =?utf-8?B?Ny9OU1JtNGR2c29LMTRESlk1c3U0YjdRaTJrZitPcmVNbGxlOEhrbGtLblNh?=
 =?utf-8?B?N3V0dzFIYUVOZXpIbFhRMzA3VW14ZVhHZkdsSGJLZWl6bmpvNFpsVDlSbTM3?=
 =?utf-8?B?ZXk4REJTK3M1cmZsNk8yYUlOWnhsVnhwd2JFc1NZUlcvUnNxVFdIZ3Z2Uk04?=
 =?utf-8?B?RE9sdC8xY3R1MXlFdzlNV09OWXk2cGxGTExMLzI2azBpR0d1R2tOT2ZoaWY4?=
 =?utf-8?B?RkRZMms2TVhQQnBPV0FBUENaa3JwUVdRbWJ5YmFKY1JIL3NTT3Z0SDQybW5Q?=
 =?utf-8?B?QmsxNVhRM0NBNUxqM0Nud0pMeDk5U2pYRDdnSUdNcnJnUkFXWlJzV0p0U2w1?=
 =?utf-8?B?YUFlcTZqY0xJU2pMUWd3ZlBrVjl4cGxRTnhnckNHUWM2YzdjNVdjWm4waDJa?=
 =?utf-8?B?a2ZGUy9hTlBFSEFZQ1JYR3N0ZGVRY251bE56TmluV2NLdmNjMGg4RVpYekU4?=
 =?utf-8?B?NkZyUDU4NDI1Q0pzYWJXVDJUc29qQ0xHdXFBOGtQbUlTODV0SzlCWmprdE9C?=
 =?utf-8?B?NDl5eHVySjB4UllVMEg3aDEvS3ZhNDdhbzA0ZDJJZjJhVkdta3ZZRitkTDk3?=
 =?utf-8?B?VFpQS3ozVXBKSFZDdkxRM2MyNG12Nlc0OGdzRkhKamhjWGNqMUM5c21WcDJO?=
 =?utf-8?B?eE9meU9DNUIvNDhDUFFGZkRyMVQ2U2o0U2daWG5kTzRZRVFMTHg5VDhEYnBI?=
 =?utf-8?Q?9ltUvntDrfH0fF0pUQRhSa92vduBb/p7KK4sE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a52613a-4600-48bb-6c0e-08df556b9b17
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:41:16.2897
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CnhZbTpVDTshZBUc5kzFe2F18vgLDHPQA0eELfQ7G5Nqz1AMt/JPNDd7uV7zxqG96OocalsVvdvXevxBvX0AKkbRFRfmk/WFf4ICYix6UYAPj6t2kWcjzgXSLD636Szv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8612

This RFC is collecting more feedbacks to device when is good time to remove
whole async_tx framework and how to remove it safely. And is overall
direction correction.

Little to no real hardware acceleration usage:
  Most systems run RAID5/6 parity calculations on the CPU using optimized
  XOR/PQ implementations, while DMAEngine-backed async_tx acceleration is
  rarely present or exercised.

Added abstraction and maintenance cost:
  async_tx introduces an extra layer between MD RAID and parity operations,
  making the code harder to understand, debug, and maintain.

Modern CPUs outperform DMA offload:
  SIMD implementations (SSE/AVX/NEON and architecture-specific RAID
  routines) often provide better performance than DMA descriptor setup and
  completion handling overhead.

Obsolete hardware dependencies:
  Many async_tx acceleration backends were designed for older DMA/XOR
  engines that are no longer common in contemporary systems.

Complex asynchronous execution model:
  Dependency chains, callback handling, and DMA transaction management
  increase code complexity without corresponding performance benefits on
  typical deployments.Simplifies RAID code paths: Removing async_tx allows
  direct use of synchronous XOR/PQ helpers, reducing indirection in raid5.c
  source code [linux/drivers/md/raid5.c].

Reduces testing burden:
  Eliminates rarely used code paths that are difficult to validate and more
  likely to accumulate latent bugs.

Aligns implementation with actual usage:
  The vast majority of MD RAID deployments already rely on software parity
  generation rather than DMA offload.

Current dmaengine support xor is

Driver File		Driver Name			First Added Date
==========================================================================
mv_xor.c		Marvell XOR Engine (mv_xor)	2008-07-08
ppc4xx/adma.c		ppc440spe ADMA (PPC4xx)		2009-12-11
fsl_raid.c		Freescale RAID Engine (fsl_re)	2015-03-03
xgene-dma.c		APM X-Gene DMA			2015-03-18
ioat/init.c		Intel IOAT DMA (ioatdma)	2015-08-11
mv_xor_v2.c		Marvell XOR Engine v2		2016-06-16
bcm-sba-raid.c		BCM SBA RAID (Broadcom)		2017-05-15

fsl_raid is for power pc SoC, which already EOF.

Pass below test script. I am not familar this part. The below test script
generate by AI. If more tests need be run, let me know.

KSFT_PASS=0
KSFT_FAIL=1
KSFT_SKIP=4

WORK_DIR=""
LOOPS=()
MD_DEV="/dev/md/ksft-raid5-$$"
MD_REAL=""
DISK_MB=16
rc=$KSFT_PASS

log() { echo "# $*"; }
fail() { echo "not ok - $*"; rc=$KSFT_FAIL; }
pass() { echo "ok - $*"; }
skip() { echo "# SKIP: $*"; exit $KSFT_SKIP; }

stop_array()
{
	[ -e "$MD_DEV" ] && mdadm --stop "$MD_DEV" >/dev/null 2>&1
	for _ in 1 2 3 4 5; do
		[ -e "$MD_DEV" ] || break
		sleep 0.2
		mdadm --stop "$MD_DEV" >/dev/null 2>&1
	done
}

cleanup()
{
	stop_array
	for l in "${LOOPS[@]}"; do
		losetup -d "$l" >/dev/null 2>&1
	done
	[ -n "$WORK_DIR" ] && rm -rf "$WORK_DIR"
}
trap cleanup EXIT

[ "$(id -u)" -eq 0 ] || skip "must run as root"
for t in mdadm losetup dd cmp truncate; do
	command -v "$t" >/dev/null || skip "$t not found"
done

WORK_DIR=$(mktemp -d) || skip "mktemp failed"

MAX_DISKS=5
for i in $(seq 0 $((MAX_DISKS - 1))); do
	truncate -s "${DISK_MB}M" "$WORK_DIR/d$i" || skip "truncate failed"
	l=$(losetup -f --show "$WORK_DIR/d$i") || skip "no loop device"
	LOOPS+=("$l")
done

wait_idle()
{
	local sys="/sys/block/$(basename "$(readlink -f "$MD_DEV")")/md"
	local i
	for i in $(seq 1 200); do
		[ "$(cat "$sys/sync_action")" = "idle" ] && return 0
		sleep 0.1
	done
	return 1
}

run_case()
{
	local level=$1 nd=$2 nfail=$3
	local name="raid$level/${nd}dev/fail$nfail"
	local devs=("${LOOPS[@]:0:$nd}")
	local sys size_kb i

	stop_array
	for d in "${devs[@]}"; do
		mdadm --zero-superblock "$d" >/dev/null 2>&1
	done

	if ! mdadm --create "$MD_DEV" --run --level="$level" \
		--raid-devices="$nd" --chunk=64 --assume-clean \
		"${devs[@]}" >"$WORK_DIR/mdadm.log" 2>&1; then
		log "$(cat "$WORK_DIR/mdadm.log")"
		echo "ok - $name # SKIP cannot create array"
		return
	fi
	MD_REAL=$(readlink -f "$MD_DEV")
	sys="/sys/block/$(basename "$MD_REAL")/md"

	size_kb=$(( $(blockdev --getsize64 "$MD_REAL") / 1024 ))
	[ "$size_kb" -gt 256 ] || { fail "$name: array too small"; return; }
	[ "$size_kb" -gt 4096 ] && size_kb=4096

	# Reference image and sequential full-stripe write.
	dd if=/dev/urandom of="$WORK_DIR/ref" bs=1024 count=$size_kb status=none
	dd if="$WORK_DIR/ref" of="$MD_REAL" bs=1024 count=$size_kb \
		oflag=direct status=none || fail "$name: sequential write"

	# Small writes: exercise read-modify-write (prexor) parity updates.
	for i in 1 5 9 17 63 64 65 127 128 200 255; do
		dd if=/dev/urandom of="$WORK_DIR/p" bs=4096 count=1 status=none
		dd if="$WORK_DIR/p" of="$MD_REAL" bs=4096 count=1 seek=$i \
			oflag=direct conv=notrunc status=none
		dd if="$WORK_DIR/p" of="$WORK_DIR/ref" bs=4096 count=1 seek=$i \
			conv=notrunc status=none
	done
	sync

	# Parity must be consistent.
	echo check > "$sys/sync_action"
	if ! wait_idle; then
		fail "$name: parity check did not finish"
	elif [ "$(cat "$sys/mismatch_cnt")" != "0" ]; then
		fail "$name: parity mismatch_cnt=$(cat "$sys/mismatch_cnt")"
	else
		pass "$name: parity consistent"
	fi

	# Healthy read-back.
	dd if="$MD_REAL" of="$WORK_DIR/out" bs=1024 count=$size_kb \
		iflag=direct status=none
	if cmp -s "$WORK_DIR/ref" "$WORK_DIR/out"; then
		pass "$name: healthy readback"
	else
		fail "$name: healthy readback"
	fi

	# Degraded read-back: forces recomputation of the missing block.
	for i in $(seq 0 $((nfail - 1))); do
		mdadm "$MD_REAL" --fail "${devs[$i]}" >/dev/null 2>&1 ||
			fail "$name: cannot fail ${devs[$i]}"
	done
	if [ "$nfail" -gt 0 ]; then
		echo 3 > /proc/sys/vm/drop_caches 2>/dev/null
		dd if="$MD_REAL" of="$WORK_DIR/out" bs=1024 count=$size_kb \
			iflag=direct status=none
		if cmp -s "$WORK_DIR/ref" "$WORK_DIR/out"; then
			pass "$name: degraded readback"
		else
			fail "$name: degraded readback"
		fi

		# Writes on a degraded array exercise rcw/compute together.
		dd if=/dev/urandom of="$WORK_DIR/p" bs=4096 count=4 status=none
		dd if="$WORK_DIR/p" of="$MD_REAL" bs=4096 count=4 seek=40 \
			oflag=direct conv=notrunc status=none
		dd if="$WORK_DIR/p" of="$WORK_DIR/ref" bs=4096 count=4 seek=40 \
			conv=notrunc status=none
		dd if="$MD_REAL" of="$WORK_DIR/out" bs=1024 count=$size_kb \
			iflag=direct status=none
		if cmp -s "$WORK_DIR/ref" "$WORK_DIR/out"; then
			pass "$name: degraded write+read"
		else
			fail "$name: degraded write+read"
		fi
	fi

	stop_array
}

run_case 5 2 0
run_case 5 2 1

run_case 5 3 0
run_case 5 3 1
run_case 5 5 1

if mdadm --help 2>&1 | grep -q level; then
	run_case 6 4 0
	run_case 6 4 2
	run_case 6 5 1
fi

[ $rc -eq $KSFT_PASS ] && echo "# all tests passed"
exit $rc

To: Alasdair Kergon <agk@redhat.com>
To: Mike Snitzer <snitzer@kernel.org>
To: Mikulas Patocka <mpatocka@redhat.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
To: Song Liu <song@kernel.org>
To: Yu Kuai <yukuai@fygo.io>
To: Li Nan <magiclinan@didiglobal.com>
To: Xiao Ni <xiao@kernel.org>
To: Dan Williams <djbw@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>
To: "David S. Miller" <davem@davemloft.net>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: dm-devel@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: linux-raid@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: Anatolij Gustschin <agust@denx.de>
Cc: Saeed Bishara <saeed@marvell.com>
Cc: Rameshwar Prasad Sahu <rsahu@apm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: Anup Patel <anup.patel@broadcom.com>
Cc: imx@lists.linux.dev

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Changes in v2:
- drop kmap_local_page()
- Use crypto_xor_cpy
- drop select ASYNC_XOR
- collect review tags
- fix check patch warning.
- Link to v1: https://patch.msgid.link/20261015-asycn_tx_remove-v1-0-056a7085e0a1@nxp.com

---
Frank Li (4):
      md/dm-integrity: replace async_tx with synchronous xor for journal
      md/raid5-ppl: replace async_tx with synchronous xor
      md/raid5: replace async_tx with synchronous xor/pq operations
      crypto: remove async_tx framework

 Documentation/crypto/async-tx-api.rst | 270 ---------------
 Documentation/crypto/index.rst        |   1 -
 crypto/Kconfig                        |   5 -
 crypto/Makefile                       |   4 -
 crypto/async_tx/Kconfig               |  28 --
 crypto/async_tx/Makefile              |   7 -
 crypto/async_tx/async_memcpy.c        |  97 ------
 crypto/async_tx/async_pq.c            | 464 --------------------------
 crypto/async_tx/async_raid6_recov.c   | 595 ----------------------------------
 crypto/async_tx/async_tx.c            | 281 ----------------
 crypto/async_tx/async_xor.c           | 380 ----------------------
 crypto/async_tx/raid6test.c           | 250 --------------
 drivers/md/Kconfig                    |   6 +-
 drivers/md/dm-integrity.c             |  22 +-
 drivers/md/raid5-log.h                |   4 +-
 drivers/md/raid5-ppl.c                |  40 +--
 drivers/md/raid5.c                    | 505 ++++++++++++++++-------------
 include/linux/async_tx.h              | 203 ------------
 18 files changed, 306 insertions(+), 2856 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261015-asycn_tx_remove-381cd003d9f7

Best regards,
--  
Frank Li <Frank.Li@nxp.com>

