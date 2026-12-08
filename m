Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762497;
	b=2Xox8d9H4GzLsX4NEmLfDUMiCHk546l4e/ANo2zU9GloXrcO7PEPDF86mQRURmKAIQgu
	 M8qDiHhrmjB2dFf8Syva+mhnzpRnWQf0vr0oIX6jvVrAGsbXNddJerDiQ6zNBKshc2itB
	 BJH8R6tRb4rYaONYvjyyTCDjt4SJ+iwy3ojmzVrBoUtcfTcTHiuVdgS4yUggeBkh74/gi
	 YiJJ+1xK+BkPMxsmHQp1SC/x5DWrmgnmdFkIGouHKL7nEloGTwLkheI+gDErL8CaY+vkM
	 mLtwsDND2tIwZNsAwPgRNsK7n5eTk71fyor0/YtEslGH5YilqTRXevA6xc60DA4aIHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762497;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=WaBKnWKU0xMcuLZzNqaHrbgGIqy9K709qSBI7/8QpAI=;
	b=YrmFjIFnglEjNWv++LN0x++Nt9GSwM5kdWnH5LyDX0bru3tvle/RaDgAzlaMQwx3bTg/
	 9dURlDY9pIkzo31DaBxOC8LvVO0rWsIv1djH+7FN4U3u3uZ4p1b0pEpzdr7nm8XZR1wf5
	 IY6q9U04EMdtqqDBiHHMBTlUVpA/0TIt/nMUP6MVLooP4bFQzuVahKdrqkR5PkWrZtUIN
	 xkP4Y/6rd7ssznwAUaDn83CuSvvnFLuA7zac6FtZLpHJYniFM1eOSRN6HITr7snZRGD2Z
	 62e4l5UFdydUwCKnRkULtXvJvivvngN/qLqDpIG817jBqgSlSPOvCiBb1GCUPkzoXZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sDWL7OZL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.4
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012004.outbound.protection.outlook.com [52.101.66.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71EC606A33E;
	Tue,  8 Dec 2026 20:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71EC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sDWL7OZL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cDHTJEjHP9osTC5Idb4JdvQ6mSyNi+QFmGmqpPi4uBD5xDH6ienvKBLLXFJwHcoPlX7jLtPM56Hotk1Sg/C5WS0aURE80g6xdf7yZMppSBNQzLZrkYdXGsJbrEsC7ViV6wapAPxQ5v6uieEOQg3UW+Vdgx7C6rRC5OqGqeOfCHW9/aWI2TOMU58LSXDsEUE81Rwc+Eu5YARF8IAmBnbqkwTk3Q/nf1bhUBfmPgpvPkFOwtQaMYhkERAi+QNUcDTOSLfoFzx1T/FGjLkchdneD2+G9zIh7HXqlMFMPrtO3cdXWzXcB82TWXxg7/Wfv4qXFpJwfhTQM2h3amOF9myyqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WaBKnWKU0xMcuLZzNqaHrbgGIqy9K709qSBI7/8QpAI=;
 b=v1Nc0I0IJ8RgW4Jj+cv6oZDE48/NIyOmpua//AmBjaYksohnvvSXxvQ5yajMpEV+JSXsgWnmNx+DUMv3iG02i/davfpGK/GfszTFZnafU5jsD5Ur1pFXp2ZkFcZqC1586mHMCCTNVNbFEzq6FA+1nSZYd08JVkZEfftSxh+dVdJJ8KXSa1TQKq3BvMdiIwt4g2TEyA+Ov6HDYMpyGWBHnMeXxw980xoT3e17kwGNdLPH5D8Y493gXpDwj7DZGyM+BDHVwL6u2eenmbNp07t+tOL8kAcHXs+1sYpjMZLmD5DSlVv1jM3hVFGdelXBKj7j9oJuZAr3NnCdpK2/Ybd8zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WaBKnWKU0xMcuLZzNqaHrbgGIqy9K709qSBI7/8QpAI=;
 b=sDWL7OZLrKalkQCQ9B4w5WqGrWqGqWCs0pQ5KxTKwXvln9TcXS5GHag6DXpoEIb9G0PY45QM1Bsr1FJDA4ONtZI6dsZbY0x/pKGaBCnlyWfdB6jfIxbLCIibesYQ9At+h0SCvJ3+K5NDwfXaMmjcBX4Yza+zskSyYWr1tJdizXdcyx6zkwl4MpfyWGKCWGIugTOu9+ZXVveS0rH5Q8jFXWlPgOevRwz4qFmogyhh2s9/KyGlsw+q6BegIAE8r6EYehXJ8yb1YVv31/N0KPrS/zsXQXPSpdXPpgwI2DHBSnHPkK6Hnfy0HbbkmeaRzQbyJ7+5OjK2h3XNsphXwbKv3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11920.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 20:41:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:41:32 +0000
From: Frank.Li@oss.nxp.com
Date: Tue, 08 Dec 2026 15:40:52 -0500
Subject: [PATCH v2 3/4] md/raid5: replace async_tx with synchronous xor/pq
 operations
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-asycn_tx_remove-v2-3-5378f7c78431@nxp.com>
References: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
In-Reply-To: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762471; l=33682;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=MvFRPVrkLalggujh4/VdYRZUnxfb05TSOoFUk8C29Jk=;
 b=3MHsCfVBp/CeYt6ocBZWRz/7kaUX1JGDScTt9ghgxwGKueDfp+qrVXeToZG3okC/1mVmd6tgQ
 dLKeCWJlx7ZBE25A5Upirazgwktpg0fK4KDYm9teFO4bxhgyGVzd0+G
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8PR22CA0005.namprd22.prod.outlook.com
 (2603:10b6:510:2d1::18) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11920:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7d85ddbf-f973-4efd-8345-0b4dbf5e2c03
request-id: c70640ee-7161-495e-ad56-08df556ba485
X-MS-Office365-Filtering-Correlation-Id: c70640ee-7161-495e-ad56-08df556ba485
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|11063799006|5023799004|261009223027099003|261021121427099003|261022113327099003|261022105027099003|261021135927099003|261021130227099003|261022075727099003|261021133027099003|261021123027099003|6133799003|921020|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261026130827099003|261102123227099003|261026135527099003|261022115727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8caBiimbZG0//rC6aDzKRHlOKxX5G0c4mDVAZ9tHf2h5jMD4nAMOuy2lyjkP0aJgAd99lIv0p5r1FH4x3+8FqRenS9JcpkGjqK99rPzAKASuH2HfxloLT3TtGDCwjWGJ3QJ8Z950+hPevZ6eOs/198MFL241GOkWvJY1GlurxbHz+J30kpfZ3d37kHvilf9PAcJB/o59L6YHMggyhFSIHLjs0GtZ2l/2OT5SBZmtLQfkngiqkR2khP1MOx8a/t7KznrDD9hcQB+CncxdZ5EOHbmKni5u/usBtVS5KqllNjtVqnrw3e3bDQI178YRwj/7QNvdDbZEgOwzJ9AnfoKrHP4JZmb+5gkJBOG4vhc1YgkNLN2B1/zkrmMAhrN40eK6Y9O2mPOvWRnI37O3JGyLNvvxfwx2ShOKaAVggZaHCOeyXl6GsRw429tV9/Vk8LmGYi1XzB3Zby6UImh6ek+/Y+Tx5X3Ix9KKZy1zja3lEHz91PI0izmPLcH9P2mSKnQN8wvkR9WfvcMo0vGZnlygvL361Y+dE8E6sOCgW+sE9EvVU1icUdiPJjGp/An0Z73Y9JbVkqVfYwBNk/mUt1qBItEwTWsfVamrqHtrwFAc92AXI2zkbEeMRmAdHG/QPLq+SxUeL51SrPTah4YwXxOk4dtMm82SyrCo2P3ozFqbyQ3SUADYfJHGdfDjbvk61PzVKGLW+l/6LlYZ779W3ZhnzA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(5023799004)(261009223027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021135927099003)(261021130227099003)(261022075727099003)(261021133027099003)(261021123027099003)(6133799003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261026130827099003)(261102123227099003)(261026135527099003)(261022115727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0lHNVF0dGsvcEVGZjExZlBqQ1RXSzBUVmtJZXcxNGhtSGJRTVhiZmlaWGVa?=
 =?utf-8?B?OGsvK1VQUHE5c3I3S0RhbWxLdmdqbXRCdGdhdVNFaEh4UkJWMGFod3l2WXIy?=
 =?utf-8?B?b2d0Sm9aUGxjdWtSVTVpN0tMdFIvbmdqaVBTTzFLbld1Q1NDZWI3VlRsOWd1?=
 =?utf-8?B?cFYrblV6NGZJeGg3SUZIUit2NVVUZzN6b0xVQTdRekJTczVQVEN5QUJPQXpu?=
 =?utf-8?B?OFVzUy9lU3puV3NEak54akZmS3pTUzJYUVhKWGl5WmdXTFVLOTNXaVQySWo2?=
 =?utf-8?B?blVhc3lFZk9teGgxY1d0eW9rQWVZb2lSWjdZQWhiSEJ3dy8zNk84azJydE5M?=
 =?utf-8?B?cVg2K0xGNENKSHpIWVEvbVoraURXZzhYZHZWMmNZYjFBUk0xblJHbWthbTdM?=
 =?utf-8?B?Vi9KSG4yZ3FFQkFOTVJOa2NOdFpPUW5qQThKc2htZDllQldWUkh2RDZCSDcx?=
 =?utf-8?B?enRzTXRtU2pZbU1hQ1J3YTE1eUFHR1NRSWlZYXpTMWNGbGkxUk5IN2llWng0?=
 =?utf-8?B?RFVrQkJ1RmJ2bzZndmZmOHU3Z0k5QjI2Q3dVa0h4eHRMVmdLR1d0OFExalEw?=
 =?utf-8?B?cERhQWN0UDg4YzdZQ1VHMng2UHpKcUZZR21MbFE1VjY5Y1libXB4ZHpiVkdV?=
 =?utf-8?B?MnNsYlJLZlFpNXorQzFuYXhxcm9mK0FOalZIdWl3SzMzTit2b3h0SzdpN241?=
 =?utf-8?B?SE53UmZ6M2pRWEtvM3Z4dTluVnF4OFNYQ21UNG5RQjlUdTlraGJ5YndqTnNI?=
 =?utf-8?B?YmhOZzNyU24vSG15WlNVUVVPcUhqYTU2ZVl0VVROMXhoeTA0aWZNR0wwZ20z?=
 =?utf-8?B?NUtqZmUyWXdzZWZuM1pUT21CZGE2NUdQZ3E0allxTUtLS1FmTjRZNWUyU00w?=
 =?utf-8?B?d0NpUzVORzRKZDZaQ3NRVHZCbnJ1NDd0ZWIydElUQWE5VEJ3M2V1ckZyb25S?=
 =?utf-8?B?UUtQMDRLa3FxclNXQzRMM3BCVTNQMEhaMkR2bmVrdWw5OWg1a0xNODhzZUdE?=
 =?utf-8?B?bmM0TndtaXpKUGFZeVArSVRkTkpCQUNCZlRRN0RmeXZkZUlpQUpLbEtURlBX?=
 =?utf-8?B?VUNkVjg2Zk5qbkY1dm56cEN4QndTa0d3VVBPUG9vYVB6QkRvbUhhTkh3cnZQ?=
 =?utf-8?B?SXRSVE9kdDk5Y1IySDJPZk5GdEFGbzFUQ3VLN0xDU1hJK01FSjl1NjczaVhX?=
 =?utf-8?B?dzdnZ0tBWnNpUzNmSmNrZ3p1RFJUMmYzQzN2RlRpWWcwSTNNUEZiY2RTaFVH?=
 =?utf-8?B?WHlqU1hPenFzNHhXQy9zMVdqMk8yVFNVeUVJVXZWMG1qQUJlemxMY3lsUUlq?=
 =?utf-8?B?VzROSGlhNUxaVi9DYXFXSE9nUU9iVjhGNk1WWG1hTGVmbCt4a210NXZUbkxJ?=
 =?utf-8?B?QkJNR2RHWUoxNUNWZXNHQTRzNFhvaVNUVHJXUS9aeCtFRU1IQUUxeUhTQWQ1?=
 =?utf-8?B?bHd5b2JmVnpKdVh3ODZrUlhiUWMyTjZRMjZZR3A0UEt1SnpDQWxJazFLS0RY?=
 =?utf-8?B?NE1lMkJ2bGNmTlMrd2E4VGt0WUh4WENVbjNNMXNMUW9mWnhCcUIzb3VxdGxq?=
 =?utf-8?B?cEhyY0kxSGl5V3lqOW05aXA4NXkrcmFrQXZ3SWVLWjZ5MkNmN1hDMU0vMHo5?=
 =?utf-8?B?UGpVclhHdUVwVnhaSm1XdmRTdTdBcUVHeWNiTXU2VjlVR29jQ0NHWndxeGNQ?=
 =?utf-8?B?MW9CMGJOTVIvZXl3dGpTYTBHclJ4QXFJVW9RRStwUTloOXJlUDRuUFFRR050?=
 =?utf-8?B?YWFMTTBmM1JJMVZnOFhYdHF5ZlExTno3TTgwWW1CSWVwcmhNc1FEY0V6NldG?=
 =?utf-8?B?T2d1YzNkWDFtQktQaTZiWWozMXQ1Y29maHlpcDVHODJzeG11NzlHeG5rbGlI?=
 =?utf-8?B?Z2dUczBySWpZYUlvMG9YY2pDR0NPRjBsVXkxRkVBWC9XN2l4bng5M0FMOFBp?=
 =?utf-8?B?bVFYampkZnFqNFBrNXBGQ25oVGhZSkpuTjBSNXY0bFZTeG9hc2VRNGVnd1p4?=
 =?utf-8?B?azhSZE1SWWtLMUFCd0x5WGFidEVUSjBnbjdaUWxudW5GdGduNmtHWFJrQXR2?=
 =?utf-8?B?Tng2ZzJaakltY1czTVZNZHpyNU1CaTBCOVVlTmlBKzQ4aUg0bDdYMGYwMmxB?=
 =?utf-8?B?QWk3WnhMVU1GYlRLaCtmY24vZUNsWEdjMzZHYnZoT2VVcUlrMFdGYTBBdmRG?=
 =?utf-8?B?ZGNlWmNCakh1Z1lPZCt0YjlNL0Q2bUQvd0w3aEx5UEk1eTVpczZnZ0pLMnBY?=
 =?utf-8?B?MWtNOTltbEVqNUxyZjQvVEpnUWpuZGVieVhmSEpvT1FjQzB4T2hEU2FsUDF3?=
 =?utf-8?B?TnVFT0JTaEgxb0E3bDVVSWtZdXdZYlBsSGJuU3lwYmhYQm1LQlZXLzRKa1Uw?=
 =?utf-8?Q?paZ0+wTRFzvSZh0b5iH51D1QJgE/+O4vj3qXy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c70640ee-7161-495e-ad56-08df556ba485
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:41:32.2104
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V9W4uYC7P0GJd3jN88r9dOk6nKBLh0kf7+7zH0zP10Dd35oJOFkplBO90xKDpyLCAUTEZJhUVprqinc6ICEspF3kby909i8vvN3CVd+zHFqpweWgKjKC0SEPZozRi1PT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11920

From: Frank Li <Frank.Li@nxp.com>

Remove all async_tx usage from drivers/md/raid5.c. Replace each
async operation with its synchronous equivalent:

- async_copy_data()     -> sync_copy_data() using kmap_local_page/memcpy
- async_memcpy()        -> memcpy() directly on page_address()
- async_xor_offs() ZERO_DST -> memset(dst,0) + xor_gen()
- async_xor_offs() DROP_DST -> xor_gen() (dest included in src ptrs)
- async_gen_syndrome()  -> raid6_gen_syndrome()
- async_gen_syndrome() PQ_XOR_DST -> raid6_xor_syndrome()
- async_raid6_datap_recov() -> raid6_datap_recov()
- async_raid6_2data_recov() -> raid6_2data_recov()
- async_xor_val_offs()  -> xor_gen() + memchr_inv()
- async_syndrome_val()  -> xor_gen() + raid6_gen_syndrome() + memcmp()
- async_trigger_callback() -> direct callback invocation
- async_tx_quiesce()    -> removed (synchronous, no-op needed)
- async_tx_issue_pending_all() -> removed (no-op)

Also remove the addr_conv_t region from the scribble buffer and
the to_addr_conv() helper since DMA address conversion is no
longer needed.

async_tx adds significant complexity and maintenance overhead while
providing little practical benefit on modern systems, where RAID parity
computation is typically performed more efficiently by CPU-based XOR/PQ
implementations than by DMA engine offload.

Replace #include <linux/async_tx.h> with #include <linux/raid/xor.h>.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/md/Kconfig |   5 +-
 drivers/md/raid5.c | 503 +++++++++++++++++++++++++++++------------------------
 2 files changed, 278 insertions(+), 230 deletions(-)

diff --git a/drivers/md/Kconfig b/drivers/md/Kconfig
index c3387d421159d..d033167c2ae26 100644
--- a/drivers/md/Kconfig
+++ b/drivers/md/Kconfig
@@ -166,11 +166,8 @@ config MD_RAID456
 	tristate "RAID-4/RAID-5/RAID-6 mode"
 	depends on BLK_DEV_MD
 	select RAID6_PQ
+	select XOR_BLOCKS
 	select CRC32
-	select ASYNC_MEMCPY
-	select ASYNC_XOR
-	select ASYNC_PQ
-	select ASYNC_RAID6_RECOV
 	help
 	  A RAID-5 set of N drives with a capacity of C MB per drive provides
 	  the capacity of C * (N - 1) MB, and protects against a failure
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 3243f2168aa2f..01511bf935994 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -38,7 +38,7 @@
 #include <linux/blkdev.h>
 #include <linux/kthread.h>
 #include <linux/raid/pq.h>
-#include <linux/async_tx.h>
+#include <linux/raid/xor.h>
 #include <linux/module.h>
 #include <linux/async.h>
 #include <linux/seq_file.h>
@@ -1373,17 +1373,14 @@ static void ops_run_io(struct stripe_head *sh, struct stripe_head_state *s)
 		defer_issue_bios(conf, head_sh->sector, &pending_bios);
 }
 
-static struct dma_async_tx_descriptor *
-async_copy_data(int frombio, struct bio *bio, struct page **page,
-	unsigned int poff, sector_t sector, struct dma_async_tx_descriptor *tx,
-	struct stripe_head *sh, int no_skipcopy)
+static void sync_copy_data(int frombio, struct bio *bio, struct page **page,
+			   unsigned int poff, sector_t sector,
+			   struct stripe_head *sh, int no_skipcopy)
 {
 	struct bio_vec bvl;
 	struct bvec_iter iter;
 	struct page *bio_page;
 	int page_offset;
-	struct async_submit_ctl submit;
-	enum async_tx_flags flags = 0;
 	struct r5conf *conf = sh->raid_conf;
 
 	if (bio->bi_iter.bi_sector >= sector)
@@ -1391,13 +1388,9 @@ async_copy_data(int frombio, struct bio *bio, struct page **page,
 	else
 		page_offset = (signed)(sector - bio->bi_iter.bi_sector) * -512;
 
-	if (frombio)
-		flags |= ASYNC_TX_FENCE;
-	init_async_submit(&submit, flags, tx, NULL, NULL, NULL);
-
 	bio_for_each_segment(bvl, bio, iter) {
 		int len = bvl.bv_len;
-		int clen;
+		int copy_len;
 		int b_offset = 0;
 
 		if (page_offset < 0) {
@@ -1407,35 +1400,39 @@ async_copy_data(int frombio, struct bio *bio, struct page **page,
 		}
 
 		if (len > 0 && page_offset + len > RAID5_STRIPE_SIZE(conf))
-			clen = RAID5_STRIPE_SIZE(conf) - page_offset;
+			copy_len = RAID5_STRIPE_SIZE(conf) - page_offset;
 		else
-			clen = len;
+			copy_len = len;
+
+		if (copy_len > 0) {
+			void *dst, *src;
 
-		if (clen > 0) {
 			b_offset += bvl.bv_offset;
 			bio_page = bvl.bv_page;
 			if (frombio) {
 				if (conf->skip_copy &&
 				    b_offset == 0 && page_offset == 0 &&
-				    clen == RAID5_STRIPE_SIZE(conf) &&
-				    !no_skipcopy)
+				    copy_len == RAID5_STRIPE_SIZE(conf) &&
+				    !no_skipcopy) {
 					*page = bio_page;
-				else
-					tx = async_memcpy(*page, bio_page, page_offset + poff,
-						  b_offset, clen, &submit);
-			} else
-				tx = async_memcpy(bio_page, *page, b_offset,
-						  page_offset + poff, clen, &submit);
+				} else {
+					src = kmap_local_page(bio_page) + b_offset;
+					dst = page_address(*page) + page_offset + poff;
+					memcpy(dst, src, copy_len);
+					kunmap_local(src);
+				}
+			} else {
+				src = page_address(*page) + page_offset + poff;
+				dst = kmap_local_page(bio_page) + b_offset;
+				memcpy(dst, src, copy_len);
+				kunmap_local(dst);
+			}
 		}
-		/* chain the operations */
-		submit.depend_tx = tx;
 
-		if (clen < len) /* hit end of page */
+		if (copy_len < len) /* hit end of page */
 			break;
 		page_offset +=  len;
 	}
-
-	return tx;
 }
 
 static void ops_complete_biofill(void *stripe_head_ref)
@@ -1478,8 +1475,6 @@ static void ops_complete_biofill(void *stripe_head_ref)
 
 static void ops_run_biofill(struct stripe_head *sh)
 {
-	struct dma_async_tx_descriptor *tx = NULL;
-	struct async_submit_ctl submit;
 	int i;
 	struct r5conf *conf = sh->raid_conf;
 
@@ -1497,17 +1492,15 @@ static void ops_run_biofill(struct stripe_head *sh)
 			spin_unlock_irq(&sh->stripe_lock);
 			while (rbi && rbi->bi_iter.bi_sector <
 				dev->sector + RAID5_STRIPE_SECTORS(conf)) {
-				tx = async_copy_data(0, rbi, &dev->page,
-						     dev->offset,
-						     dev->sector, tx, sh, 0);
+				sync_copy_data(0, rbi, &dev->page,
+					       dev->offset, dev->sector, sh, 0);
 				rbi = r5_next_bio(conf, rbi, dev->sector);
 			}
 		}
 	}
 
 	atomic_inc(&sh->count);
-	init_async_submit(&submit, ASYNC_TX_ACK, tx, ops_complete_biofill, sh, NULL);
-	async_trigger_callback(&submit);
+	ops_complete_biofill(sh);
 }
 
 static void mark_target_uptodate(struct stripe_head *sh, int target)
@@ -1541,30 +1534,20 @@ static void ops_complete_compute(void *stripe_head_ref)
 	raid5_release_stripe(sh);
 }
 
-/* return a pointer to the address conversion region of the scribble buffer */
+/* return a pointer to the page-pointer region of the scribble buffer */
 static struct page **to_addr_page(struct raid5_percpu *percpu, int i)
 {
 	return percpu->scribble + i * percpu->scribble_obj_size;
 }
 
-/* return a pointer to the address conversion region of the scribble buffer */
-static addr_conv_t *to_addr_conv(struct stripe_head *sh,
-				 struct raid5_percpu *percpu, int i)
-{
-	return (void *) (to_addr_page(percpu, i) + sh->disks + 2);
-}
-
-/*
- * Return a pointer to record offset address.
- */
+/* return a pointer to the offset array in the scribble buffer */
 static unsigned int *
 to_addr_offs(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
-	return (unsigned int *) (to_addr_conv(sh, percpu, 0) + sh->disks + 2);
+	return (unsigned int *)(to_addr_page(percpu, 0) + sh->disks + 2);
 }
 
-static struct dma_async_tx_descriptor *
-ops_run_compute5(struct stripe_head *sh, struct raid5_percpu *percpu)
+static void ops_run_compute5(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	int disks = sh->disks;
 	struct page **xor_srcs = to_addr_page(percpu, 0);
@@ -1573,9 +1556,10 @@ ops_run_compute5(struct stripe_head *sh, struct raid5_percpu *percpu)
 	struct r5dev *tgt = &sh->dev[target];
 	struct page *xor_dest = tgt->page;
 	unsigned int off_dest = tgt->offset;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
 	int count = 0;
-	struct dma_async_tx_descriptor *tx;
-	struct async_submit_ctl submit;
+	void **ptrs = (void **)xor_srcs;
+	void *dst;
 	int i;
 
 	BUG_ON(sh->batch_head);
@@ -1593,16 +1577,17 @@ ops_run_compute5(struct stripe_head *sh, struct raid5_percpu *percpu)
 
 	atomic_inc(&sh->count);
 
-	init_async_submit(&submit, ASYNC_TX_FENCE|ASYNC_TX_XOR_ZERO_DST, NULL,
-			  ops_complete_compute, sh, to_addr_conv(sh, percpu, 0));
-	if (unlikely(count == 1))
-		tx = async_memcpy(xor_dest, xor_srcs[0], off_dest, off_srcs[0],
-				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
-	else
-		tx = async_xor_offs(xor_dest, off_dest, xor_srcs, off_srcs, count,
-				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
+	dst = page_address(xor_dest) + off_dest;
+	if (unlikely(count == 1)) {
+		memcpy(dst, page_address(xor_srcs[0]) + off_srcs[0], len);
+	} else {
+		for (i = 0; i < count; i++)
+			ptrs[i] = page_address(xor_srcs[i]) + off_srcs[i];
+		memset(dst, 0, len);
+		xor_gen(dst, ptrs, count, len);
+	}
 
-	return tx;
+	ops_complete_compute(sh);
 }
 
 /* set_syndrome_sources - populate source buffers for gen_syndrome
@@ -1613,7 +1598,7 @@ ops_run_compute5(struct stripe_head *sh, struct raid5_percpu *percpu)
  * Populates srcs in proper layout order for the stripe and returns the
  * 'count' of sources to be used in a call to async_gen_syndrome.  The P
  * destination buffer is recorded in srcs[count] and the Q destination
- * is recorded in srcs[count+1]].
+ * is recorded in srcs[count + 1]].
  */
 static int set_syndrome_sources(struct page **srcs,
 				unsigned int *offs,
@@ -1660,19 +1645,18 @@ static int set_syndrome_sources(struct page **srcs,
 	return syndrome_disks;
 }
 
-static struct dma_async_tx_descriptor *
-ops_run_compute6_1(struct stripe_head *sh, struct raid5_percpu *percpu)
+static void ops_run_compute6_1(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	int disks = sh->disks;
 	struct page **blocks = to_addr_page(percpu, 0);
 	unsigned int *offs = to_addr_offs(sh, percpu);
 	int target;
 	int qd_idx = sh->qd_idx;
-	struct dma_async_tx_descriptor *tx;
-	struct async_submit_ctl submit;
 	struct r5dev *tgt;
 	struct page *dest;
 	unsigned int dest_off;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
+	void **ptrs = (void **)blocks;
 	int i;
 	int count;
 
@@ -1698,14 +1682,19 @@ ops_run_compute6_1(struct stripe_head *sh, struct raid5_percpu *percpu)
 	if (target == qd_idx) {
 		count = set_syndrome_sources(blocks, offs, sh, SYNDROME_SRC_ALL);
 		blocks[count] = NULL; /* regenerating p is not necessary */
-		BUG_ON(blocks[count+1] != dest); /* q should already be set */
-		init_async_submit(&submit, ASYNC_TX_FENCE, NULL,
-				  ops_complete_compute, sh,
-				  to_addr_conv(sh, percpu, 0));
-		tx = async_gen_syndrome(blocks, offs, count+2,
-				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
+		/* q should already be set */
+		WARN_ON_ONCE(blocks[count + 1] != dest);
+		for (i = 0; i < count + 2; i++) {
+			if (blocks[i])
+				ptrs[i] = page_address(blocks[i]) + offs[i];
+			else
+				ptrs[i] = NULL;
+		}
+		raid6_gen_syndrome(count + 2, len, ptrs);
 	} else {
 		/* Compute any data- or p-drive using XOR */
+		void *dst = page_address(dest) + dest_off;
+
 		count = 0;
 		for (i = disks; i-- ; ) {
 			if (i == target || i == qd_idx)
@@ -1713,19 +1702,16 @@ ops_run_compute6_1(struct stripe_head *sh, struct raid5_percpu *percpu)
 			offs[count] = sh->dev[i].offset;
 			blocks[count++] = sh->dev[i].page;
 		}
-
-		init_async_submit(&submit, ASYNC_TX_FENCE|ASYNC_TX_XOR_ZERO_DST,
-				  NULL, ops_complete_compute, sh,
-				  to_addr_conv(sh, percpu, 0));
-		tx = async_xor_offs(dest, dest_off, blocks, offs, count,
-				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
+		for (i = 0; i < count; i++)
+			ptrs[i] = page_address(blocks[i]) + offs[i];
+		memset(dst, 0, len);
+		xor_gen(dst, ptrs, count, len);
 	}
 
-	return tx;
+	ops_complete_compute(sh);
 }
 
-static struct dma_async_tx_descriptor *
-ops_run_compute6_2(struct stripe_head *sh, struct raid5_percpu *percpu)
+static void ops_run_compute6_2(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	int i, count, disks = sh->disks;
 	int syndrome_disks = sh->ddf_layout ? disks : disks-2;
@@ -1735,10 +1721,10 @@ ops_run_compute6_2(struct stripe_head *sh, struct raid5_percpu *percpu)
 	int target2 = sh->ops.target2;
 	struct r5dev *tgt = &sh->dev[target];
 	struct r5dev *tgt2 = &sh->dev[target2];
-	struct dma_async_tx_descriptor *tx;
 	struct page **blocks = to_addr_page(percpu, 0);
 	unsigned int *offs = to_addr_offs(sh, percpu);
-	struct async_submit_ctl submit;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
+	void **ptrs = (void **)blocks;
 
 	BUG_ON(sh->batch_head);
 	pr_debug("%s: stripe %llu block1: %d block2: %d\n",
@@ -1777,21 +1763,23 @@ ops_run_compute6_2(struct stripe_head *sh, struct raid5_percpu *percpu)
 
 	atomic_inc(&sh->count);
 
-	if (failb == syndrome_disks+1) {
+	if (failb == syndrome_disks + 1) {
 		/* Q disk is one of the missing disks */
 		if (faila == syndrome_disks) {
 			/* Missing P+Q, just recompute */
-			init_async_submit(&submit, ASYNC_TX_FENCE, NULL,
-					  ops_complete_compute, sh,
-					  to_addr_conv(sh, percpu, 0));
-			return async_gen_syndrome(blocks, offs, syndrome_disks+2,
-						  RAID5_STRIPE_SIZE(sh->raid_conf),
-						  &submit);
+			for (i = 0; i < syndrome_disks + 2; i++) {
+				if (blocks[i])
+					ptrs[i] = page_address(blocks[i]) + offs[i];
+				else
+					ptrs[i] = NULL;
+			}
+			raid6_gen_syndrome(syndrome_disks + 2, len, ptrs);
 		} else {
 			struct page *dest;
 			unsigned int dest_off;
 			int data_target;
 			int qd_idx = sh->qd_idx;
+			void *d;
 
 			/* Missing D+Q: recompute D from P, then recompute Q */
 			if (target == qd_idx)
@@ -1808,40 +1796,38 @@ ops_run_compute6_2(struct stripe_head *sh, struct raid5_percpu *percpu)
 			}
 			dest = sh->dev[data_target].page;
 			dest_off = sh->dev[data_target].offset;
-			init_async_submit(&submit,
-					  ASYNC_TX_FENCE|ASYNC_TX_XOR_ZERO_DST,
-					  NULL, NULL, NULL,
-					  to_addr_conv(sh, percpu, 0));
-			tx = async_xor_offs(dest, dest_off, blocks, offs, count,
-				       RAID5_STRIPE_SIZE(sh->raid_conf),
-				       &submit);
+			d = page_address(dest) + dest_off;
+			for (i = 0; i < count; i++)
+				ptrs[i] = page_address(blocks[i]) + offs[i];
+			memset(d, 0, len);
+			xor_gen(d, ptrs, count, len);
 
 			count = set_syndrome_sources(blocks, offs, sh, SYNDROME_SRC_ALL);
-			init_async_submit(&submit, ASYNC_TX_FENCE, tx,
-					  ops_complete_compute, sh,
-					  to_addr_conv(sh, percpu, 0));
-			return async_gen_syndrome(blocks, offs, count+2,
-						  RAID5_STRIPE_SIZE(sh->raid_conf),
-						  &submit);
+			for (i = 0; i < count + 2; i++) {
+				if (blocks[i])
+					ptrs[i] = page_address(blocks[i]) + offs[i];
+				else
+					ptrs[i] = NULL;
+			}
+			raid6_gen_syndrome(count + 2, len, ptrs);
 		}
 	} else {
-		init_async_submit(&submit, ASYNC_TX_FENCE, NULL,
-				  ops_complete_compute, sh,
-				  to_addr_conv(sh, percpu, 0));
+		for (i = 0; i < syndrome_disks + 2; i++) {
+			if (blocks[i])
+				ptrs[i] = page_address(blocks[i]) + offs[i];
+			else
+				ptrs[i] = NULL;
+		}
 		if (failb == syndrome_disks) {
 			/* We're missing D+P. */
-			return async_raid6_datap_recov(syndrome_disks+2,
-						RAID5_STRIPE_SIZE(sh->raid_conf),
-						faila,
-						blocks, offs, &submit);
+			raid6_recov_datap(syndrome_disks + 2, len, faila, ptrs);
 		} else {
 			/* We're missing D+D. */
-			return async_raid6_2data_recov(syndrome_disks+2,
-						RAID5_STRIPE_SIZE(sh->raid_conf),
-						faila, failb,
-						blocks, offs, &submit);
+			raid6_recov_2data(syndrome_disks + 2, len, faila, failb, ptrs);
 		}
 	}
+
+	ops_complete_compute(sh);
 }
 
 static void ops_complete_prexor(void *stripe_head_ref)
@@ -1859,15 +1845,14 @@ static void ops_complete_prexor(void *stripe_head_ref)
 		r5c_release_extra_page(sh);
 }
 
-static struct dma_async_tx_descriptor *
-ops_run_prexor5(struct stripe_head *sh, struct raid5_percpu *percpu,
-		struct dma_async_tx_descriptor *tx)
+static void ops_run_prexor5(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	int disks = sh->disks;
 	struct page **xor_srcs = to_addr_page(percpu, 0);
 	unsigned int *off_srcs = to_addr_offs(sh, percpu);
 	int count = 0, pd_idx = sh->pd_idx, i;
-	struct async_submit_ctl submit;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
+	void **ptrs = (void **)xor_srcs;
 
 	/* existing parity data subtracted */
 	unsigned int off_dest = off_srcs[count] = sh->dev[pd_idx].offset;
@@ -1893,38 +1878,60 @@ ops_run_prexor5(struct stripe_head *sh, struct raid5_percpu *percpu,
 		}
 	}
 
-	init_async_submit(&submit, ASYNC_TX_FENCE|ASYNC_TX_XOR_DROP_DST, tx,
-			  ops_complete_prexor, sh, to_addr_conv(sh, percpu, 0));
-	tx = async_xor_offs(xor_dest, off_dest, xor_srcs, off_srcs, count,
-			RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
+	/*
+	 * xor_gen() computes dst ^= srcs[], so the parity page (entry 0) must
+	 * not be passed as a source, otherwise it would cancel itself.
+	 */
+	if (count > 1) {
+		for (i = 1; i < count; i++)
+			ptrs[i - 1] = page_address(xor_srcs[i]) + off_srcs[i];
+		xor_gen(page_address(xor_dest) + off_dest, ptrs, count - 1,
+			len);
+	}
 
-	return tx;
+	ops_complete_prexor(sh);
 }
 
-static struct dma_async_tx_descriptor *
-ops_run_prexor6(struct stripe_head *sh, struct raid5_percpu *percpu,
-		struct dma_async_tx_descriptor *tx)
+static void ops_run_prexor6(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	struct page **blocks = to_addr_page(percpu, 0);
 	unsigned int *offs = to_addr_offs(sh, percpu);
-	int count;
-	struct async_submit_ctl submit;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
+	void **ptrs = (void **)blocks;
+	int count, i, start = -1, stop = -1;
 
 	pr_debug("%s: stripe %llu\n", __func__,
 		(unsigned long long)sh->sector);
 
 	count = set_syndrome_sources(blocks, offs, sh, SYNDROME_SRC_WANT_DRAIN);
 
-	init_async_submit(&submit, ASYNC_TX_FENCE|ASYNC_TX_PQ_XOR_DST, tx,
-			  ops_complete_prexor, sh, to_addr_conv(sh, percpu, 0));
-	tx = async_gen_syndrome(blocks, offs, count+2,
-			RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
+	/* PQ_XOR_DST: use xor_syndrome to fold in only the changed disks */
+	for (i = 0; i < count; i++) {
+		if (blocks[i]) {
+			if (start < 0)
+				start = i;
+			stop = i;
+		}
+		if (blocks[i])
+			ptrs[i] = page_address(blocks[i]) + offs[i];
+		else
+			ptrs[i] = NULL;
+	}
+	/* P slot */
+	ptrs[count] = blocks[count] ? page_address(blocks[count]) + offs[count] : NULL;
+	/* Q slot */
+	ptrs[count + 1] = blocks[count + 1] ?
+			  page_address(blocks[count + 1]) + offs[count + 1] : NULL;
+
+	if (start >= 0 && raid6_can_xor_syndrome())
+		raid6_xor_syndrome(count + 2, start, stop, len, ptrs);
+	else
+		raid6_gen_syndrome(count + 2, len, ptrs);
 
-	return tx;
+	ops_complete_prexor(sh);
 }
 
-static struct dma_async_tx_descriptor *
-ops_run_biodrain(struct stripe_head *sh, struct dma_async_tx_descriptor *tx)
+static void ops_run_biodrain(struct stripe_head *sh)
 {
 	struct r5conf *conf = sh->raid_conf;
 	int disks = sh->disks;
@@ -1967,10 +1974,10 @@ ops_run_biodrain(struct stripe_head *sh, struct dma_async_tx_descriptor *tx)
 				if (bio_op(wbi) == REQ_OP_DISCARD)
 					set_bit(R5_Discard, &dev->flags);
 				else {
-					tx = async_copy_data(1, wbi, &dev->page,
-							     dev->offset,
-							     dev->sector, tx, sh,
-							     r5c_is_writeback(conf->log));
+					sync_copy_data(1, wbi, &dev->page,
+						       dev->offset,
+						       dev->sector, sh,
+						       r5c_is_writeback(conf->log));
 					if (dev->page != dev->orig_page &&
 					    !r5c_is_writeback(conf->log)) {
 						set_bit(R5_SkipCopy, &dev->flags);
@@ -1991,8 +1998,6 @@ ops_run_biodrain(struct stripe_head *sh, struct dma_async_tx_descriptor *tx)
 			}
 		}
 	}
-
-	return tx;
 }
 
 static void ops_complete_reconstruct(void *stripe_head_ref)
@@ -2043,18 +2048,16 @@ static void ops_complete_reconstruct(void *stripe_head_ref)
 }
 
 static void
-ops_run_reconstruct5(struct stripe_head *sh, struct raid5_percpu *percpu,
-		     struct dma_async_tx_descriptor *tx)
+ops_run_reconstruct5(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	int disks = sh->disks;
 	struct page **xor_srcs;
 	unsigned int *off_srcs;
-	struct async_submit_ctl submit;
 	int count, pd_idx = sh->pd_idx, i;
 	struct page *xor_dest;
 	unsigned int off_dest;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
 	int prexor = 0;
-	unsigned long flags;
 	int j = 0;
 	struct stripe_head *head_sh = sh;
 	int last_stripe;
@@ -2113,45 +2116,58 @@ ops_run_reconstruct5(struct stripe_head *sh, struct raid5_percpu *percpu,
 	last_stripe = !head_sh->batch_head ||
 		list_first_entry(&sh->batch_list,
 				 struct stripe_head, batch_list) == head_sh;
-	if (last_stripe) {
-		flags = ASYNC_TX_ACK |
-			(prexor ? ASYNC_TX_XOR_DROP_DST : ASYNC_TX_XOR_ZERO_DST);
 
-		atomic_inc(&head_sh->count);
-		init_async_submit(&submit, flags, tx, ops_complete_reconstruct, head_sh,
-				  to_addr_conv(sh, percpu, j));
-	} else {
-		flags = prexor ? ASYNC_TX_XOR_DROP_DST : ASYNC_TX_XOR_ZERO_DST;
-		init_async_submit(&submit, flags, tx, NULL, NULL,
-				  to_addr_conv(sh, percpu, j));
+	{
+		void **ptrs = (void **)xor_srcs;
+		void *dst = page_address(xor_dest) + off_dest;
+
+		if (unlikely(count == 1)) {
+			/*
+			 * With prexor the only source is the destination
+			 * itself, so there is nothing to do.
+			 */
+			if (!prexor)
+				memcpy(dst, page_address(xor_srcs[0]) + off_srcs[0], len);
+		} else {
+			int k;
+
+			if (prexor) {
+				/* entry 0 is the destination, skip it */
+				for (k = 1; k < count; k++)
+					ptrs[k - 1] = page_address(xor_srcs[k]) +
+						      off_srcs[k];
+				xor_gen(dst, ptrs, count - 1, len);
+			} else {
+				for (k = 0; k < count; k++)
+					ptrs[k] = page_address(xor_srcs[k]) +
+						  off_srcs[k];
+				memset(dst, 0, len);
+				xor_gen(dst, ptrs, count, len);
+			}
+		}
 	}
 
-	if (unlikely(count == 1))
-		tx = async_memcpy(xor_dest, xor_srcs[0], off_dest, off_srcs[0],
-				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
-	else
-		tx = async_xor_offs(xor_dest, off_dest, xor_srcs, off_srcs, count,
-				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
 	if (!last_stripe) {
 		j++;
 		sh = list_first_entry(&sh->batch_list, struct stripe_head,
 				      batch_list);
 		goto again;
 	}
+
+	atomic_inc(&head_sh->count);
+	ops_complete_reconstruct(head_sh);
 }
 
 static void
-ops_run_reconstruct6(struct stripe_head *sh, struct raid5_percpu *percpu,
-		     struct dma_async_tx_descriptor *tx)
+ops_run_reconstruct6(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
-	struct async_submit_ctl submit;
 	struct page **blocks;
 	unsigned int *offs;
 	int count, i, j = 0;
 	struct stripe_head *head_sh = sh;
 	int last_stripe;
-	int synflags;
-	unsigned long txflags;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
+	int prexor_mode;
 
 	pr_debug("%s: stripe %llu\n", __func__, (unsigned long long)sh->sector);
 
@@ -2173,34 +2189,44 @@ ops_run_reconstruct6(struct stripe_head *sh, struct raid5_percpu *percpu,
 	blocks = to_addr_page(percpu, j);
 	offs = to_addr_offs(sh, percpu);
 
-	if (sh->reconstruct_state == reconstruct_state_prexor_drain_run) {
-		synflags = SYNDROME_SRC_WRITTEN;
-		txflags = ASYNC_TX_ACK | ASYNC_TX_PQ_XOR_DST;
-	} else {
-		synflags = SYNDROME_SRC_ALL;
-		txflags = ASYNC_TX_ACK;
-	}
-
-	count = set_syndrome_sources(blocks, offs, sh, synflags);
+	prexor_mode = (sh->reconstruct_state == reconstruct_state_prexor_drain_run);
+	count = set_syndrome_sources(blocks, offs, sh,
+				     prexor_mode ? SYNDROME_SRC_WRITTEN : SYNDROME_SRC_ALL);
 	last_stripe = !head_sh->batch_head ||
 		list_first_entry(&sh->batch_list,
 				 struct stripe_head, batch_list) == head_sh;
 
-	if (last_stripe) {
-		atomic_inc(&head_sh->count);
-		init_async_submit(&submit, txflags, tx, ops_complete_reconstruct,
-				  head_sh, to_addr_conv(sh, percpu, j));
-	} else
-		init_async_submit(&submit, 0, tx, NULL, NULL,
-				  to_addr_conv(sh, percpu, j));
-	tx = async_gen_syndrome(blocks, offs, count+2,
-			RAID5_STRIPE_SIZE(sh->raid_conf),  &submit);
+	{
+		void **ptrs = (void **)blocks;
+		int start = -1, stop = -1;
+
+		for (i = 0; i < count; i++) {
+			if (blocks[i]) {
+				if (start < 0)
+					start = i;
+				stop = i;
+			}
+			ptrs[i] = blocks[i] ? page_address(blocks[i]) + offs[i] : NULL;
+		}
+		for (i = count; i < count + 2; i++)
+			ptrs[i] = blocks[i] ?
+				  page_address(blocks[i]) + offs[i] : NULL;
+
+		if (prexor_mode && start >= 0 && raid6_can_xor_syndrome())
+			raid6_xor_syndrome(count + 2, start, stop, len, ptrs);
+		else
+			raid6_gen_syndrome(count + 2, len, ptrs);
+	}
+
 	if (!last_stripe) {
 		j++;
 		sh = list_first_entry(&sh->batch_list, struct stripe_head,
 				      batch_list);
 		goto again;
 	}
+
+	atomic_inc(&head_sh->count);
+	ops_complete_reconstruct(head_sh);
 }
 
 static void ops_complete_check(void *stripe_head_ref)
@@ -2224,8 +2250,8 @@ static void ops_run_check_p(struct stripe_head *sh, struct raid5_percpu *percpu)
 	unsigned int off_dest;
 	struct page **xor_srcs = to_addr_page(percpu, 0);
 	unsigned int *off_srcs = to_addr_offs(sh, percpu);
-	struct dma_async_tx_descriptor *tx;
-	struct async_submit_ctl submit;
+	void **ptrs = (void **)xor_srcs;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
 	int count;
 	int i;
 
@@ -2245,23 +2271,29 @@ static void ops_run_check_p(struct stripe_head *sh, struct raid5_percpu *percpu)
 		xor_srcs[count++] = sh->dev[i].page;
 	}
 
-	init_async_submit(&submit, 0, NULL, NULL, NULL,
-			  to_addr_conv(sh, percpu, 0));
-	tx = async_xor_val_offs(xor_dest, off_dest, xor_srcs, off_srcs, count,
-			   RAID5_STRIPE_SIZE(sh->raid_conf),
-			   &sh->ops.zero_sum_result, &submit);
+	/*
+	 * xor_gen() computes dst ^= srcs[]. With dst = P and srcs = data
+	 * blocks (entry 0 is P itself and must be skipped), the result is
+	 * zero iff parity is consistent.
+	 */
+	for (i = 1; i < count; i++)
+		ptrs[i - 1] = page_address(xor_srcs[i]) + off_srcs[i];
+	xor_gen(page_address(xor_dest) + off_dest, ptrs, count - 1, len);
+	sh->ops.zero_sum_result =
+		!!memchr_inv(page_address(xor_dest) + off_dest, 0, len) << SUM_CHECK_P;
 
 	atomic_inc(&sh->count);
-	init_async_submit(&submit, ASYNC_TX_ACK, tx, ops_complete_check, sh, NULL);
-	tx = async_trigger_callback(&submit);
+	ops_complete_check(sh);
 }
 
 static void ops_run_check_pq(struct stripe_head *sh, struct raid5_percpu *percpu, int checkp)
 {
 	struct page **srcs = to_addr_page(percpu, 0);
 	unsigned int *offs = to_addr_offs(sh, percpu);
-	struct async_submit_ctl submit;
-	int count;
+	size_t len = RAID5_STRIPE_SIZE(sh->raid_conf);
+	struct page *spare = percpu->spare_page;
+	void **ptrs = (void **)srcs;
+	int count, i;
 
 	pr_debug("%s: stripe %llu checkp: %d\n", __func__,
 		(unsigned long long)sh->sector, checkp);
@@ -2271,18 +2303,51 @@ static void ops_run_check_pq(struct stripe_head *sh, struct raid5_percpu *percpu
 	if (!checkp)
 		srcs[count] = NULL;
 
+	sh->ops.zero_sum_result = 0;
 	atomic_inc(&sh->count);
-	init_async_submit(&submit, ASYNC_TX_ACK, NULL, ops_complete_check,
-			  sh, to_addr_conv(sh, percpu, 0));
-	async_syndrome_val(srcs, offs, count+2,
-			   RAID5_STRIPE_SIZE(sh->raid_conf),
-			   &sh->ops.zero_sum_result, percpu->spare_page, 0, &submit);
+
+	if (srcs[count]) {
+		/* Check P: XOR all data into spare, compare with P. */
+		int xcnt = 0;
+		void *s = page_address(spare);
+		struct page *p_src = srcs[count];
+		unsigned int p_off = offs[count];
+
+		for (i = 0; i < count; i++) {
+			if (srcs[i])
+				ptrs[xcnt++] = page_address(srcs[i]) + offs[i];
+		}
+		memset(s, 0, len);
+		if (xcnt)
+			xor_gen(s, ptrs, xcnt, len);
+		sh->ops.zero_sum_result |=
+			!!memcmp(page_address(p_src) + p_off, s, len) << SUM_CHECK_P;
+	}
+
+	if (srcs[count + 1]) {
+		/* Check Q: recompute syndrome, compare with Q. */
+		struct page *q_src = srcs[count + 1];
+		unsigned int q_off = offs[count + 1];
+		void *s = page_address(spare);
+
+		/* Re-populate srcs for Q-only syndrome computation. */
+		count = set_syndrome_sources(srcs, offs, sh, SYNDROME_SRC_ALL);
+		srcs[count]   = NULL;  /* skip P regen */
+		srcs[count + 1] = spare;
+		offs[count + 1] = 0;
+		for (i = 0; i <= count + 1; i++)
+			ptrs[i] = srcs[i] ? page_address(srcs[i]) + offs[i] : NULL;
+		raid6_gen_syndrome(count + 2, len, ptrs);
+		sh->ops.zero_sum_result |=
+			!!memcmp(page_address(q_src) + q_off, s, len) << SUM_CHECK_Q;
+	}
+
+	ops_complete_check(sh);
 }
 
 static void raid_run_ops(struct stripe_head *sh, unsigned long ops_request)
 {
 	int overlap_clear = 0, i, disks = sh->disks;
-	struct dma_async_tx_descriptor *tx = NULL;
 	struct r5conf *conf = sh->raid_conf;
 	int level = conf->level;
 	struct raid5_percpu *percpu;
@@ -2296,38 +2361,35 @@ static void raid_run_ops(struct stripe_head *sh, unsigned long ops_request)
 
 	if (test_bit(STRIPE_OP_COMPUTE_BLK, &ops_request)) {
 		if (level < 6)
-			tx = ops_run_compute5(sh, percpu);
+			ops_run_compute5(sh, percpu);
 		else {
 			if (sh->ops.target2 < 0 || sh->ops.target < 0)
-				tx = ops_run_compute6_1(sh, percpu);
+				ops_run_compute6_1(sh, percpu);
 			else
-				tx = ops_run_compute6_2(sh, percpu);
+				ops_run_compute6_2(sh, percpu);
 		}
-		/* terminate the chain if reconstruct is not set to be run */
-		if (tx && !test_bit(STRIPE_OP_RECONSTRUCT, &ops_request))
-			async_tx_ack(tx);
 	}
 
 	if (test_bit(STRIPE_OP_PREXOR, &ops_request)) {
 		if (level < 6)
-			tx = ops_run_prexor5(sh, percpu, tx);
+			ops_run_prexor5(sh, percpu);
 		else
-			tx = ops_run_prexor6(sh, percpu, tx);
+			ops_run_prexor6(sh, percpu);
 	}
 
 	if (test_bit(STRIPE_OP_PARTIAL_PARITY, &ops_request))
 		ops_run_partial_parity(sh, percpu);
 
 	if (test_bit(STRIPE_OP_BIODRAIN, &ops_request)) {
-		tx = ops_run_biodrain(sh, tx);
+		ops_run_biodrain(sh);
 		overlap_clear++;
 	}
 
 	if (test_bit(STRIPE_OP_RECONSTRUCT, &ops_request)) {
 		if (level < 6)
-			ops_run_reconstruct5(sh, percpu, tx);
+			ops_run_reconstruct5(sh, percpu);
 		else
-			ops_run_reconstruct6(sh, percpu, tx);
+			ops_run_reconstruct6(sh, percpu);
 	}
 
 	if (test_bit(STRIPE_OP_CHECK, &ops_request)) {
@@ -2455,8 +2517,7 @@ static int grow_stripes(struct r5conf *conf, int num)
  *
  * The scribble buffer size must be enough to contain:
  * 1/ a struct page pointer for each device in the array +2
- * 2/ room to convert each entry in (1) to its corresponding dma
- *    (dma_map_page()) or page (page_address()) address.
+ * 2/ an unsigned int offset for each entry in (1)
  *
  * Note: the +2 is for the destination buffers of the ddf/raid6 case where we
  * calculate over all devices (not just the data blocks), using zeros in place
@@ -2467,7 +2528,6 @@ static int scribble_alloc(struct raid5_percpu *percpu,
 {
 	size_t obj_size =
 		sizeof(struct page *) * (num + 2) +
-		sizeof(addr_conv_t) * (num + 2) +
 		sizeof(unsigned int) * (num + 2);
 	void *scribble;
 
@@ -4658,14 +4718,12 @@ static void handle_stripe_expansion(struct r5conf *conf, struct stripe_head *sh)
 	/* We have read all the blocks in this stripe and now we need to
 	 * copy some of them into a target stripe for expand.
 	 */
-	struct dma_async_tx_descriptor *tx = NULL;
 	BUG_ON(sh->batch_head);
 	clear_bit(STRIPE_EXPAND_SOURCE, &sh->state);
 	for (i = 0; i < sh->disks; i++)
 		if (i != sh->pd_idx && i != sh->qd_idx) {
 			int dd_idx, j;
 			struct stripe_head *sh2;
-			struct async_submit_ctl submit;
 
 			sector_t bn = raid5_compute_blocknr(sh, i, 1);
 			sector_t s = raid5_compute_sector(conf, bn, 0,
@@ -4685,12 +4743,9 @@ static void handle_stripe_expansion(struct r5conf *conf, struct stripe_head *sh)
 				continue;
 			}
 
-			/* place all the copies on one channel */
-			init_async_submit(&submit, 0, tx, NULL, NULL, NULL);
-			tx = async_memcpy(sh2->dev[dd_idx].page,
-					  sh->dev[i].page, sh2->dev[dd_idx].offset,
-					  sh->dev[i].offset, RAID5_STRIPE_SIZE(conf),
-					  &submit);
+			memcpy(page_address(sh2->dev[dd_idx].page) + sh2->dev[dd_idx].offset,
+			       page_address(sh->dev[i].page) + sh->dev[i].offset,
+			       RAID5_STRIPE_SIZE(conf));
 
 			set_bit(R5_Expanded, &sh2->dev[dd_idx].flags);
 			set_bit(R5_UPTODATE, &sh2->dev[dd_idx].flags);
@@ -4706,8 +4761,6 @@ static void handle_stripe_expansion(struct r5conf *conf, struct stripe_head *sh)
 			raid5_release_stripe(sh2);
 
 		}
-	/* done submitting copies, wait for them to complete */
-	async_tx_quiesce(&tx);
 }
 
 static void analyse_stripe(struct stripe_head *sh, struct stripe_head_state *s)
@@ -6944,7 +6997,6 @@ static void raid5_do_work(struct work_struct *work)
 
 	r5l_flush_stripe_to_raid(conf->log);
 
-	async_tx_issue_pending_all();
 	blk_finish_plug(&plug);
 
 	pr_debug("--- raid5worker inactive\n");
@@ -7038,7 +7090,6 @@ static void raid5d(struct md_thread *thread)
 
 	r5l_flush_stripe_to_raid(conf->log);
 
-	async_tx_issue_pending_all();
 	blk_finish_plug(&plug);
 
 	pr_debug("--- raid5d inactive\n");

-- 
2.43.0

