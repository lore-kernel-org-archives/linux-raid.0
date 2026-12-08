Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762490;
	b=BU590zm9UOOd4+KPtPc46ZExGsexsljyPIl/nX+V6dZBhMoCA9bgS71C3/s9W/dDWJqw
	 lUYRkjIfVD9wfQYnDCSgqrvJX8aaqVA4kDB7lKF+iFsbJjX1nkDMvcwDRG+ihnGWQdhZ8
	 7pVUAWXvjDs1tIW4iYa1fiTMensDx+pw4yNby9HbRi6FDohe34DkA9kHdBsH93++YditM
	 wi981Z290BM6snILrgCdV5u0CCilmxtm+L2bHbDXwEO3Gi1m/kXZ1HZUQ6puOIqHpu34N
	 KlyLnCOVvuf2HWYwtqIqJI8ayZEwirQu5pbwk3egEQ55KgFPAjUjta+F07yrGEbbt8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762490;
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
	bh=r9dQ8CzRxKmtaWWDcG/ofc4jDrv+u20vS/sD2ZnzPnM=;
	b=vLrMePBZ+qCkJbQ2BTZIB4XFM9dZalUkNZOif8VtndjUIlCrysjbiz/FzABrGk8ARGeY
	 6gynB7/6Qp36bcfjsn4ljrr3ppLAEsL5wQ+l9XcprDpDT/q1mRYYX9lLmI+tFlPyxB5QO
	 I+PIVKgOiNewc4pw6OLt7+SAjgeBcvRekIdpi6X3yuBTsk0WC4gT3oA2D4+pTgvmINnYs
	 d5Nx9iv7dkPtA+XxNetmfNl7ur63uXD83+MZI3l+LeP4NfR+Sw/6zIXHM5EY71knOQxLw
	 kYI+hXIQu/DdsyM4jUxZNTzqlgM09lS/fstfcW6+7cUg6kW2CB4kcBTcY3I1AMbGniQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rDB+ifTT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.42
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012042.outbound.protection.outlook.com [52.101.66.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E864606A32D;
	Tue,  8 Dec 2026 20:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E864606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rDB+ifTT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bAZ8t+SBJbNoM5OVOWiicm3lpL9dkyi0I8jzathV0iyLGI6A2zh/L0Yv9kDviiWTngJySDw8KX3hmHl/btWNHr8djQuv9ZTg8ZAVTwrHxzo2B0+fhiV1AfINQ6hkfQi51pKlxSEAl5hNIJCiwPQp08efBDSILZiwFIr1ysgyzd9SOg4TKkk1T7jIer6UXy7jMr20M78rLXyE3kFxl2rUbhJZynfyXYbbp9c7ooQUzloZfGVdddxez6fkB5nkYqJ4KJQRPZ0RoWYWKOXefmAKlYFxED5Zt5onjM4K3sEfrzkMWgKnMCjozLNrro16RmDw9eNhAVMGtqXSYpp1JeL3Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r9dQ8CzRxKmtaWWDcG/ofc4jDrv+u20vS/sD2ZnzPnM=;
 b=tyMhihEpxwMgu9Tz/Fgo09EexCsQzsfiWha9PdPRsVCUgvFFKyUas1K0k4i9XNHMmPaS7uLzukOIZlinWuDfDajKsLsVRQJj56Zv3H6hBv/a9D+QsOMRFAv9IvObObzNR3gxp4aYnwXnK+VXNpEJNBu3FXgmMTPF/x6fpwNDgrwilJRKIJFRDDNzmN4ThnQWm2oR8s4dzU8s2h780lfY9dQVz8KPWZLZ7cHfptYRlzQPwiARuUlJ0ziltHLb+Jf33oC8GsTTYMShGWzO70qsS9F+5KKmIcWy+9fl8iuWZjc95U4IaSf+fx6KeqmQuKWEfnKrQsVBl8ldBG9QX+6PpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r9dQ8CzRxKmtaWWDcG/ofc4jDrv+u20vS/sD2ZnzPnM=;
 b=rDB+ifTTmoroxkbURCNV77KlCS5xHI2q3pf4weRioVtFYg83SdNgQLdslbAtJfRpLF1sSLrQNN6I+c6WIOw03pM+OIw3/PEulrm0NXDS3sDPQhsGYwZzG29vNXnzIyd9UVgx44DjmwQH9dG69nsjZd8Nuj5ivxuN52oyvkOuZ/xvveHpKpRRAcKHQB//H/1vGFLLfIsrM/3uo8qvMlMO5miCBeBM74NCWjl49HemFFrjY1D8rGAaCfJHtZ178wdoCSGguL1by2QXTh83/UvRZDmnzatZNdSTcPd+a+S8c1qdvp0Bznrqu/Fu9Q9wjXuQb4UmHCx9jKcrTHnoMldJYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PR04MB11203.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 20:41:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:41:27 +0000
From: Frank.Li@oss.nxp.com
Date: Tue, 08 Dec 2026 15:40:51 -0500
Subject: [PATCH v2 2/4] md/raid5-ppl: replace async_tx with synchronous xor
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-asycn_tx_remove-v2-2-5378f7c78431@nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762471; l=4348;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=pUBMyK2lTWeRrgf4VL6jHGXB4usGKP2li6M9vpfJmk0=;
 b=OISKeMYKNUN/0qx6FgBK5emK3ocbvOSmnU5qPlNG8ZSeVyOdQcy941BoUCdZtFsx26ZKM4vj0
 koJCK7F29izCsmzlTjHzTnW+KEfUFuq0QTvjxliMxrKBQMHEznQ1+eZ
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8PR21CA0007.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA3PR04MB11203:EE_
X-MS-PublicTrafficType: Email
client-request-id: cb089dd1-5a76-41fc-8615-718ef56d3bcd
request-id: 1af73f5f-2d62-4bef-d278-08df556ba187
X-MS-Office365-Filtering-Correlation-Id: 1af73f5f-2d62-4bef-d278-08df556ba187
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|19092799006|23010399003|10067099003|22082099003|18002099003|261009223027099003|261021123027099003|261021121427099003|261021133027099003|261021135927099003|261021130227099003|261022113327099003|261022075727099003|261022105027099003|261022115727099003|921020|261026130827099003|261026140227099003|261026121527099003|261026135527099003|261028144727099003|56012099006|11063799006|261102123227099003|260925022911599003|260925021911599003|260925021311599003;
X-Microsoft-Antispam-Message-Info:
	ivEMKY02rzjWa0z92SutqPckD4aESeIZywzCvr1SGEmc72IGijiHgdB+luNbSguN55raOCLRks2BG2PAoBZqxWNSJzumJIGXOdrlJsSW851Go4FqB/aFV70/L3A0EJ6DFWugaPa8Djyce3Yzwu7RumKgeEitumetw/XVg6Ipw+ZV4eV0SvdeN83EdS1nLCoDogjuv5t6uF45DS8gJFhZGgndwEefU29YyORI3Ree6fNmqQwED1giWmCu0AJFvZKpf+HR0/AaIvvO1IuK/ejw+OSuHn2RriYJ3vAbyzRQeeVojIMX3nxc2mpC11NNY43b11ssiTHoFXdLi+ILAZlr2iAo0kMmVmVqBGRShMktw7MiLfa+pizG047GSpXtjY9RhUfA0QLQ0aeYDgmNVr5tpnN4ktI3/98+b/1Ac5URqNtao5N2AzvXdp0HjFvyU4RvCvwf8F2yPr1XMXg9TBpuFm32m4PsxjWvX836yinBf5/+lOgMj23HuPgNFj3PpCGrrnfh6pQfU1BvbbagxN6RgDWolUa9InthyEEcJn0lHMWIQSb+RI1Jopvngo2pN7KfMaInuHS6E9e2/wkIRfe1GiZq43zitZenLUpBPL74IWt2+CzUzX8Y+/ff1zSFbgtO2kYqC0f1rMptu/I+B+1xwEaofMAYItFbgSxR6ucu7/O9FPktZroNfv9bcIZzx5+z0W5UWdD4uKWSkFIhtsaksg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(19092799006)(23010399003)(10067099003)(22082099003)(18002099003)(261009223027099003)(261021123027099003)(261021121427099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022113327099003)(261022075727099003)(261022105027099003)(261022115727099003)(921020)(261026130827099003)(261026140227099003)(261026121527099003)(261026135527099003)(261028144727099003)(56012099006)(11063799006)(261102123227099003)(260925022911599003)(260925021911599003)(260925021311599003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?STVLUnMwczdUWTlFVVJoSlR3WGdJWDYvWThTRkt0Rm81SnVWUVdtQUk4cDUx?=
 =?utf-8?B?bDNLTm54NlZXb3R6eHJpYXM2S0FOS2lzM0NLTDlBbVFxNHZkS3NQakFiK0I2?=
 =?utf-8?B?V3JmbmVtN2xmdVpUbFpUSFMva3VWVHI0bUJ4K3hJU08zNU5oVkZWZ0oxdnE1?=
 =?utf-8?B?ZFVTTnFySnd0WnhJK0FOVkdaUWtZODZHRVFUOWxvcHNUV1ZJSS9hNFd2bkMv?=
 =?utf-8?B?MCtsMkF5a2VmNVZQSWxmeHZWL0JxeGdWSGJIaWlWb3d1WEV0SURsWkJXaWZv?=
 =?utf-8?B?MGw3VDBvc05SVklFQTV2ZWREWXRMcWFHZFU1dE9QOE9PdDloeWllR3djU2oy?=
 =?utf-8?B?b2twWVdNN012QlB1MUpjOExUb2wxRTFmRWJvT0RiMDYyeEI1ZXdsZjROK01V?=
 =?utf-8?B?SEhpNVlIVUdEdlVPeEcxcnhWbWs1RGVBWEJNMFd6UmtwT3RUd3U4MnBFRkg2?=
 =?utf-8?B?UzVqVTlmZGFnaEhjYU5tQ01aTkNvNTg0Um1seXRqNUh0c2t1dzFkNWZ2SGF4?=
 =?utf-8?B?LzY3dUtYYzFkTllZVnQ3TzM5S2tOdXl5UlhjbWJFbW9KSTB5OGhsRU5vTUNx?=
 =?utf-8?B?TW5ubnRXTnZrb0V1dVhOZEZjbUFRUlR0T0ZaMzdJbTI5cUFtUmdpL2txVE0z?=
 =?utf-8?B?SVFGVHpaSWRqQkYvbHExK0l3bGtvM3NUNzNJbDRHSWU0ZU1FcmJFMUxmejFI?=
 =?utf-8?B?WDh6VE1Qd2xRMWpvb3FmZlBQTm04V3V5Y2xwWWtEaW9QUkh4MjZLL2wveXBT?=
 =?utf-8?B?ZkEzd2czeEJhbk82SXBOTEFONTV5ZmNKVTdwc2swUnN5ZFBlUmIrbTJZbUJJ?=
 =?utf-8?B?Qmwrd0JaejFJUkFGOXQ2bkpLRkNuMHBiUEozN0ovOU5nRklqM0xveXRoQ2Vj?=
 =?utf-8?B?a1VnK25NNktYTVRFYnZMTUNwQkZISXdVYVVIbXNCSGtnR2lTL0g0dTlxYTkz?=
 =?utf-8?B?SEZYbUVzczJaUE1LL2Q4b3lFUDB3MVU0djlSc1BvQm12MHNpRUcxRnpyV04z?=
 =?utf-8?B?MmFxZXdweS9kN2kxUlVpYlMvbENDb2J3dCtLamZpWUlDR09PZ09xYjJvZE1W?=
 =?utf-8?B?L0QrbEw5ZGxUem9HTkMySzVXYmJ0UU5RdlByUWNQN3VvRWJKY3BhaTFXN2kv?=
 =?utf-8?B?RTNiV05NQ0JpTzcxVnM2TXVXRXV2Z3d2SlRZcm83RGJ6QlluaFhxdTUrWWxq?=
 =?utf-8?B?M3I4bG5uT0MxaE5KYmZBc241NmhNYUpxZXE1ZnhmQW1CMXVPcGJUQjU3K1hK?=
 =?utf-8?B?Q1A2ZC8yMlFOdlpUdmRuWkZBMzJJM29ZOTdHRzdqS0RVVkM0M3dkSHRYZ250?=
 =?utf-8?B?NVJpQmhIWTlKeWowRVdKR0cvbGpvbHpoTUFtQWFEakdkS1hNeGlFVUZocHpt?=
 =?utf-8?B?Z2RJRmdMTklvb3JGUDdteVNxSlVxK3EzQWRMcG9pVUpPM2w2a1JmNWFSMFlJ?=
 =?utf-8?B?eTNqcWdKNlExdzhHUjBYNWZFZnRJSDc5K3M2ZVYrQmdqZlpZajJHUWVJSWdw?=
 =?utf-8?B?Tkw5RVJQS242Ny9NakxkQ3hlNjZlS2g1bXRscVJNUi85SUVqNHJhdGRyNmFM?=
 =?utf-8?B?WFBLbGJod3hiZUxpYUxobHlsb3AxQ2VaK2ZoSmV0M0xWWE5qWVBmSzRLM2gz?=
 =?utf-8?B?VFdFVG9sUGFoM0RQNW5FWGVrUFRqdHlzOU5qcjdKWkVOSmJxaHBkM2d3bDVJ?=
 =?utf-8?B?a0dHdnlQcU1PTm5LNjhHeDBmTkFkWEpDdGkrNDR2QUpwYTNYclM0ajdGSnJi?=
 =?utf-8?B?TkVyam5nUUUwZkFKU3pGakVSZHFBc3JmbHEyd3VlNzVzd1M0djNaVGpiV3ky?=
 =?utf-8?B?QzdqR1QxQllsSXY1QlgxMERMbXQvcU9GcCtISGxZbk9qbk9MRWVNQUk0MjR5?=
 =?utf-8?B?cGtyVkZOcDFIc1p4YjFlcmFncnJyc1RjNWsyb1BEbXc3OFpFNlBaTE1nK0FR?=
 =?utf-8?B?MXEvbVR1T0VYSU9ib25rZTdod2YvQUdtbUhNeEgzb0RIaCthUGRMcmcwRUVl?=
 =?utf-8?B?dXFEclBVYmVOSnBzSy81QVNmYnZZYmppckpRNVJGSmlsdlp1UmN1UWNMMENv?=
 =?utf-8?B?bkRRTDRZWFA4c0NrTUViOU9EM0RDMURDdVFnOUFndm1yaXMwV2hCZHJOWEZQ?=
 =?utf-8?B?aDFiNm0wUWc1dGJ3UkQ0Q2dYdDY5NER1YVhGU0pSV0lDeDhRSWloMGtMTHZa?=
 =?utf-8?B?dTJXUW5sV29iZzR6Vnc3K0k1TGxRVXc3ZW8xRk9zUjJlODBzMkVJRmprdEZ6?=
 =?utf-8?B?Y0RvNmNLZzJkMC9MOG5MQ1V3d2NmR0FDTm0wV3NWSmxlbE5MYjN6NjdhQ012?=
 =?utf-8?B?QVJiZlc5cDZkVGJDK0hqVzlNZ0JHelpmN2JhSEFCcXFTaVRkOExGakRVelRy?=
 =?utf-8?Q?Df3DWrhvcbe3rSXiBDoR2aK7kAULjOmohh9JT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1af73f5f-2d62-4bef-d278-08df556ba187
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:41:27.0433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6qHA3F99AFsBEnr6eeFkVcghhWh7ID6VyfGQHaPkCYAYuEZttFS09f3eW3HwDE2lpOUX8gdCoAZWeqW+xSmK1sW0/qXQRIW7G267AC6VzCCSXVQQE5Jhmtz+JaR1Fb3i
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11203

From: Frank Li <Frank.Li@nxp.com>

Remove the async_tx dependency from ops_run_partial_parity() and
ppl_xor().  The function now returns void and operates synchronously:

- count==1: copy_page() replaces async_memcpy
- count>1:  memcpy + xor_blocks() replaces async_xor
- ppl_xor(): xor_blocks() replaces async_xor + async_tx_quiesce

Drop #include <linux/async_tx.h> and add #include <linux/xor.h>.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/md/raid5-log.h |  4 +---
 drivers/md/raid5-ppl.c | 40 ++++++++++++++++------------------------
 drivers/md/raid5.c     |  2 +-
 3 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/md/raid5-log.h b/drivers/md/raid5-log.h
index c8332502669e5..52408067a40cb 100644
--- a/drivers/md/raid5-log.h
+++ b/drivers/md/raid5-log.h
@@ -31,9 +31,7 @@ void r5c_update_on_rdev_error(struct mddev *mddev, struct md_rdev *rdev);
 bool r5c_big_stripe_cached(struct r5conf *conf, sector_t sect);
 int r5l_start(struct r5l_log *log);
 
-struct dma_async_tx_descriptor *
-ops_run_partial_parity(struct stripe_head *sh, struct raid5_percpu *percpu,
-		       struct dma_async_tx_descriptor *tx);
+void ops_run_partial_parity(struct stripe_head *sh, struct raid5_percpu *percpu);
 int ppl_init_log(struct r5conf *conf);
 void ppl_exit_log(struct r5conf *conf);
 int ppl_write_stripe(struct r5conf *conf, struct stripe_head *sh);
diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 0530632f9d2a1..9855a2d6e710e 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -8,7 +8,7 @@
 #include <linux/blkdev.h>
 #include <linux/slab.h>
 #include <linux/crc32c.h>
-#include <linux/async_tx.h>
+#include <linux/raid/xor.h>
 #include <linux/raid/md_p.h>
 #include "md.h"
 #include "raid5.h"
@@ -154,14 +154,11 @@ struct ppl_io_unit {
 	struct bio_vec biovec[PPL_IO_INLINE_BVECS];
 };
 
-struct dma_async_tx_descriptor *
-ops_run_partial_parity(struct stripe_head *sh, struct raid5_percpu *percpu,
-		       struct dma_async_tx_descriptor *tx)
+void ops_run_partial_parity(struct stripe_head *sh, struct raid5_percpu *percpu)
 {
 	int disks = sh->disks;
 	struct page **srcs = percpu->scribble;
 	int count = 0, pd_idx = sh->pd_idx, i;
-	struct async_submit_ctl submit;
 
 	pr_debug("%s: stripe %llu\n", __func__, (unsigned long long)sh->sector);
 
@@ -186,20 +183,20 @@ ops_run_partial_parity(struct stripe_head *sh, struct raid5_percpu *percpu,
 				srcs[count++] = dev->page;
 		}
 	} else {
-		return tx;
+		return;
 	}
 
-	init_async_submit(&submit, ASYNC_TX_FENCE|ASYNC_TX_XOR_ZERO_DST, tx,
-			  NULL, sh, (void *) (srcs + sh->disks + 2));
-
-	if (count == 1)
-		tx = async_memcpy(sh->ppl_page, srcs[0], 0, 0, PAGE_SIZE,
-				  &submit);
-	else
-		tx = async_xor(sh->ppl_page, srcs, 0, count, PAGE_SIZE,
-			       &submit);
+	if (count == 1) {
+		copy_page(page_address(sh->ppl_page), page_address(srcs[0]));
+	} else {
+		void *dest = page_address(sh->ppl_page);
+		void **ptrs = (void **)srcs;
+		int j;
 
-	return tx;
+		for (j = 0; j < count; j++)
+			ptrs[j] = page_address(srcs[j]);
+		xor_gen(dest, ptrs, count, PAGE_SIZE);
+	}
 }
 
 static void *ppl_io_pool_alloc(gfp_t gfp_mask, void *pool_data)
@@ -706,15 +703,10 @@ void ppl_stripe_write_finished(struct stripe_head *sh)
 
 static void ppl_xor(int size, struct page *page1, struct page *page2)
 {
-	struct async_submit_ctl submit;
-	struct dma_async_tx_descriptor *tx;
-	struct page *xor_srcs[] = { page1, page2 };
-
-	init_async_submit(&submit, ASYNC_TX_ACK|ASYNC_TX_XOR_DROP_DST,
-			  NULL, NULL, NULL, NULL);
-	tx = async_xor(page1, xor_srcs, 0, 2, size, &submit);
+	void *dest = page_address(page1);
+	void *ptrs[2] = { dest, page_address(page2) };
 
-	async_tx_quiesce(&tx);
+	xor_gen(dest, ptrs, 2, size);
 }
 
 /*
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index d52adf81065a7..3243f2168aa2f 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -2316,7 +2316,7 @@ static void raid_run_ops(struct stripe_head *sh, unsigned long ops_request)
 	}
 
 	if (test_bit(STRIPE_OP_PARTIAL_PARITY, &ops_request))
-		tx = ops_run_partial_parity(sh, percpu, tx);
+		ops_run_partial_parity(sh, percpu);
 
 	if (test_bit(STRIPE_OP_BIODRAIN, &ops_request)) {
 		tx = ops_run_biodrain(sh, tx);

-- 
2.43.0

