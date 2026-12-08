Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762487;
	b=MsvkG9WxYCkRKLbDdZgbspeMHnASIbC5r8vg1qJSGDfrGeT2xe59A4hws02wnR5aEtUF
	 EYbtHvMTE2pga1lUxHpyt7kPnbhUNYTIQBBR/LNpHicVodMKnYM3cGagXB+FjBCvnuEPX
	 8zU8BKOq6lwnDfqH2cNS2ku77QKAqO8H34YsldeV/TiXWSAQpBG8d1qw0WRfe7H8uINIF
	 KGPjMBeQ6IMjNd32ByaE+i1BdGSTXwvBlXZpNegT1nQK0GXoPKDPzdEgPpDcm7RbogPm/
	 u41jVXSH/BLMsvQsvP1+jWAem+5tams+NFcdqvKQQaZeaSYEXY6aCJJwX4GWFVyYcbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762487;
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
	bh=RVByG229YHfu2AxQ5B+NXrnmO0oYQvKJYH6xWLYTPQw=;
	b=ImradG8wX5rs6iR/DzuBP6lZrYf27/NSNLW88lgoVK6dgiJi1nAf5jAw6FforSfmezg0
	 6R5fk13lSvqsBK3mIczHdQe6yi5Th6nrDbg/p/zHgJCjr4kEZ3gGlkeIL2QX9GkNQIcAN
	 LDLFyf/P2uU5qwcFKVffEKNdse6Ql8N76ipg/CRkU8MdblAop58L2iVLBTTe4mpO9PbWD
	 Y5WtZZ/zROQWq+kcfmx5HLEy39caHuu2IBB8nXdU/CtOlg9bwvh0NFORKR9oFwDqGyelO
	 hTcDKHVWArQqHHAiwKKTbDT2d0EJjL0v5z5Hl456JtsoXMaC4/ugYNU5BZdVabyLiuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QG+mQZGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15947606A330;
	Tue,  8 Dec 2026 20:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15947606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QG+mQZGT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mhyl8hrCjhc7yZU+XRsPBHCD0WgDLVjvegG213z3VgdostAkHbGF1aPXEPoOcovu6duZ/yJZRsnZLD+JXz7i9t3dtFdTS3KNMOELpAGJQu5H8SsLwe89lonfzr4KpqTn5TDDEsMNUHLlhjnMNMtItWkDI1TLs+rvOuHhhMIizvBf081Kl2JGDBkQ+LT6o9U2j0ka5/rFXLw6m8zdNrwBlAl2RFydd7ksdOCGh5GN99Wr/mklMIP7Wup+tBPkUWt79tzDX/FddBJSNiQ66b59u6APM51VpQcuZpMIEl3Wc64PqxIN2j6DZZR9AFp16Ml/6B1InKLe4Mfue0/Pj3k6/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RVByG229YHfu2AxQ5B+NXrnmO0oYQvKJYH6xWLYTPQw=;
 b=qpV91fJRQTwQdNyQJavcL8+u/YfRYkseizF7dYmYsUh8F3vJyBG84dZg7Iqg4z9Axp46f/E7JVM21Ni/ojByGhRcZY5WjVOcYWNYwwcFSI1O/3jTzA0Hq0paURsgCTBUw28fTZIE/cc4CBHCVgzsyq42Nf4oeiaRzUbiaNehvMbDWZdmY74FqPw8vLf1PHCu8gfcUv68yCOkMqX1xxnPyKBFB6DndeiUNazIyP8Zgvemr2221syXx2NcB6+XKrRhWWHqnDNkkJuZ1w6x1chpYmlhWxxPGmahAj1Nd5lJWVhnbaDH9NCbQazy00X8I1K0PSrWjKHH2URZgKL0PS1SSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RVByG229YHfu2AxQ5B+NXrnmO0oYQvKJYH6xWLYTPQw=;
 b=QG+mQZGTWUHTyl03CrwtSZwBx2CiqC3OJVySZISvv7tPrc5v5bjDKSlEaz5AgbeEVMtvpaWRsXMfmzfDoVhRRe/d200pPiuxOOMNUjAVheQJm/uafCU8USwr3U1o+NIL7aVJqijzTBQJJDbiTJlyMenqucDkuThW58SU+dxpe41cPUw3b4Ee1nGjfSMoFD1pJxJM/kvZNXI5O4f0Hgbj5qi5pmS9tpQF5+Wo+hyh35LwtmSFPsdFqIvlvPTUuXPoAZGTK8QhFoej5LM/Dgd7q6Me5k/sbv5X4Fl+/D1Ty9Wenj2CMtW271LtamkpszneQEeKG22PUgxFRCBpY5gNJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PR04MB11203.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 20:41:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:41:21 +0000
From: Frank.Li@oss.nxp.com
Date: Tue, 08 Dec 2026 15:40:50 -0500
Subject: [PATCH v2 1/4] md/dm-integrity: replace async_tx with synchronous
 xor for journal
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-asycn_tx_remove-v2-1-5378f7c78431@nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762471; l=3714;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=XR+0MNszSjGTfAab9PT105TO+kYlJtx/lySSGxsVCTA=;
 b=ONS1hozNhPXu261CV1N/oZBc8U8m18srPTlBIBp6YX6X8x0TXSqwiZzB5GQjL/KsAp3Cx+9bo
 m+R2BA9HKFzACAjJejsInOqBNAfU/+vxXxB0V7ukS+95bVAX5u3gQTF
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH7PR17CA0053.namprd17.prod.outlook.com
 (2603:10b6:510:325::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
client-request-id: ac2614c2-6537-448b-beaf-aff9511a73a5
request-id: 3186930f-2696-460c-4072-08df556b9e1b
X-MS-Office365-Filtering-Correlation-Id: 3186930f-2696-460c-4072-08df556b9e1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|19092799006|23010399003|10067099003|22082099003|18002099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|921020|261026121527099003|56012099006|11063799006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	PC8eiyfU8Q4nIrWc8BUwRY/5XLOGOvVQR96//ISgvO8MaCvMTCX7Q6YPHYqRmJF3RlsFp2ppU+nqIG+jUWSZIVB4GnU+J8hyur31bjhk7Yw/a/ogahUWqYv56AX5cZGntWK24g8wTsA0G3+z2x3KK8MHStkgn90oEwHQEQG2jOZvaRiFVAcJag6UPG1Ih2kpHzkJ0vRNp55AvKzioBiW5t+2j2N+fY7MTe3usX8X8BzjnI+5iYhv0tHk5aKdHFpt3uUYx41+gJgqCK8833Tr0vtSQ9eTwSLn1K6alogiw7XHp7QlMN4tCWXwUF65oXoQ+ZtiU75UFEX4b9EDnkrNVUL8X0JuYv2G7VYmxmWnaFFyQIc1N1Tg4lVg3cIFvhx3+D6bnx15PEIEMSvdC5G8nq3t2Ka5OThpCPrmhKbTlVi76pQq6wcWXb7FrSh9oGtE2UouMroNAtoMTOq2p+KW0nnYjf4lDE9ZjHqdWkZt4RRgsGmjp/S8Dew8Q7dl3s+DwxNmWVENqmcvXlS/QuyNKW18roNjVUFi4SyZ1BlKkX0qB/GY05T558Pt2mEZ8eShX0BtSbT0RXVsj3wFC1zHDb85dj/LaS1WxfKAfo951BuG3P2tjZIXEGlcIcQIt4UcqidTbklkgxO1rlEemd9/q2MXc4c0jhzZSvrxorqJttEVAFBZqmdN3LmqcoRQY0plrPTJ7vLVplVBvHEWf/hNOw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(19092799006)(23010399003)(10067099003)(22082099003)(18002099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(921020)(261026121527099003)(56012099006)(11063799006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MTcvTzVEOElkMmJFdDI3WDkzWmxyei9BZ3o2NWUraXhtYmIvd1JsSVZpdGFY?=
 =?utf-8?B?VzBHWVhYdUdpQ0hEckxVcXB3aXNpdExjTmdSM1IxeVdScHJGa1JmNEJXVmxS?=
 =?utf-8?B?ZG1mM01JY3lhb1ZwaGRtOWtvNkFtWVlrVW13bkJwMld1WVlHTW9HazZUMTY4?=
 =?utf-8?B?REcxN25CWCtTWmhzMlJkaVNkbWtUVmpJak52WnRQbHlpalZmMTlVV0ZQZGxJ?=
 =?utf-8?B?Z3pMNWx5L21wRXZiUGZQSzcwcUpFVEU3Rkl6ZHpxZkduNFh2eU5iL2lzMy9t?=
 =?utf-8?B?eERkNDhFcEVCcUt5NWpaN3pCQjN5YkZDTlZpeGhMemNZU1k0UlNienpuM21x?=
 =?utf-8?B?dWpXUHRlRWNkTENnKzNpSlRQOTF5OU5PSFZkbmltTUZWZUw4eENxWE5MazlM?=
 =?utf-8?B?S0dKcGVibUhxRkNscGhHSGZ2VnY5c056RTFiQUIwakdEdDZRVEZyMHM1dEh4?=
 =?utf-8?B?UmZHbjlFUkduUllaVVBzWk4xQS9RL09QeEROSmU1d3RoTGdCQ1JFazRhajFm?=
 =?utf-8?B?TFRBY2pDVlgvc3BtOEZ4ZmxYdGdydW03OXRjanR6SkhZOXI5eldBZWJDcHV0?=
 =?utf-8?B?blNyQW0yTFZDTkIyWEJKRGtZR3FyYlJZQmFoLzZMWk1HYzIxOEpBSmQ2bzFV?=
 =?utf-8?B?MWxwN3I3a0dKY3ZFZGtuWlBMZFpZRE5pUDd6VGg1RG1PSExIWk55d2RDT2d0?=
 =?utf-8?B?MXBpWUFEdHlOTDNzNk84QkNWWmhERDhVYXBocVE2VzFlbnBMbzhDQWQ0VG8y?=
 =?utf-8?B?OWNlbkwxcFVyczFjbXF4UFRwSG1kS004bzdVU1NjcUp5bGc1WU1uSFA1MWN2?=
 =?utf-8?B?RnpQa2NVcG4zdkxaa3BYVHR4OG5jbFJEQmRTZmh2VWpjYnZ2R0VjbU1jWk81?=
 =?utf-8?B?Rm9SL3l5NmZRV3V0RlpCMWxQbU02em5YSFlzSm5LL0cxSUhqN29iRG9adWho?=
 =?utf-8?B?SWpUODByUy82TkttZUxUaC8yazl6WnZDKzY3WHBPQ3FQU0JQVkZMMzVLTDBo?=
 =?utf-8?B?dnFZbllKNGZ5RTZOMWJpNUFjbkN6UEtWZ3pPNktxWGdxVmNHaE5EWUVOZnkv?=
 =?utf-8?B?dDgvWmxCMmtONXJ1NzN6L2psOXd4ZFM5T0FPVTJzVGxQUlY3SHBrL0ZvRjNT?=
 =?utf-8?B?dDRtMlM5VHlSUW41Tm83N0ZwN3UyTHQzZnEveGxveWJwVGVHcEZNbW9DT2gr?=
 =?utf-8?B?VmRJbXJnSmw1Z2F6ckFOZVo0ckxpcElLME0xUU8xTTNHRWxqLzBTTjArdlhO?=
 =?utf-8?B?RTBsS2ExTWprOHZ2TmlYQTN6MTVPVzQyaDNSNlkyUGIwdkpaMXU4cjkrWXUx?=
 =?utf-8?B?NHVaeUhHRGUwdjdnNUhKYVRlY3h6aTloYnoxZVlTby94UVh1dWsyZ3lSeFpy?=
 =?utf-8?B?dHp6bTZ5cmFkOVNMYWFGSzMvRTVSOVJQNTl4eCtEWlBQVW13dVdZclFtWHM2?=
 =?utf-8?B?cEd1Mzk1LzN0VFQ3a1RGRndGQWFsbUUxb3d2ejlwMkt3b1lTZkRONXlBSHM3?=
 =?utf-8?B?RGdVS0pGZjB5Ni9qMEVMTVlNWTNiaDRMY0pISnRrMXhhWEZia2pGUWlFMVJo?=
 =?utf-8?B?dlBraENDNmc4QVRqRVRMTGRRUEpPN2xpNHFIQ0RER2RHY0d6SE0rWXUvRExP?=
 =?utf-8?B?MzhsSlVWNVdieDl4czBpN0Z1US9ja0JQZ0QvOGE5a1BEMCtEdm5Rc2E3cWhN?=
 =?utf-8?B?a0FkSkR1QVZ5Y3VPMnpXZWNFcVZkMkk1NytjQjcvSlR5Ri9BRVV1eEd2Wkdi?=
 =?utf-8?B?Yzd0dmR6bEF5bVBjVEtEUmZuQ09aSE9kYngxZVZGU1BqYnZGc1VFUHdKajNn?=
 =?utf-8?B?amk3bk5jd2dJaUF3UGgrbWtkeENxdnJLekdScVhNNk40NTduL2hwTGhGTmdN?=
 =?utf-8?B?Q1U5T0x1U1NoVkFLNWR4andRMmlpN3BUT1VOQ05MVFFVakI3RFFwVHRQWEFo?=
 =?utf-8?B?aE5FZTVUWHloTytxUEFNbkFkRXRndUtDcTMyb2ptUkpKaVJzZUNPN0lqWGxi?=
 =?utf-8?B?TGxBQWF5V0xybzcxZkpWN21LRDlpemZyM0drOG9mTU5uT1l6U213bzBMRWg4?=
 =?utf-8?B?WXk5YUNua1NvalFGb0prOS9mQTRsY01VdHlGYlYxcHJ5N1hvb1U4bENuNERW?=
 =?utf-8?B?NHl2b1lOMnFmaDJrOGk5SW5YTFlyTVBjTDVlWStobXdZakQ5T0tabUplWWQz?=
 =?utf-8?B?S0pCYjF4Ui9HeU1WdjZYclZpMTBoS3d5WFNUNlpNMG9zKzRyZnRhbFFBNjVU?=
 =?utf-8?B?VnJEZjZjbXRkQU9PR0psVERkcml5S1k2T0EzSzZSSWVtUHFHVDFOWUpsLzVO?=
 =?utf-8?B?d2Ewdi9mWUcrTFErbDBPd1YzTlpNaDcxWXk2ZzU4VTRIbCtvMW5GSUpKamZQ?=
 =?utf-8?Q?Y0h+3HFh6oQIfWy1RLbh9WwBuH/h+eqyv1fih?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3186930f-2696-460c-4072-08df556b9e1b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:41:21.2957
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZGVscUyeCpyhU0dCr85gfAWFGEhLNfy9gHPa2ChXnmhldH3h6WLNyF5JM+hjmSUCHQP+ks9oOQUnwv535fPqVNd9A0PCLFMAVNAMiPjv+8mq163y4McfZHkOFOXa0NuW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11203

From: Frank Li <Frank.Li@nxp.com>

Remove the dependency on the async_tx framework from dm-integrity's
xor_journal() function.  The async_xor() + async_tx_issue_pending_all()
pattern is replaced with a direct crypto_xor_cpy() per page, which is
simpler and removes the need for #include <linux/async_tx.h> and the
'select ASYNC_XOR' in CONFIG_DM_INTEGRITY.

The journal pages are allocated in lowmem, so they are accessed with
lowmem_page_address() instead of kmap_local_page(), as is done
elsewhere in this file.

crypto_xor_cpy() is used rather than xor_gen() because it handles the
arbitrary alignment and length of the journal sections without
requiring xor_gen()'s alignment and multi-source block setup.

Reviewed-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/md/Kconfig        |  1 -
 drivers/md/dm-integrity.c | 22 ++++++++++------------
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/md/Kconfig b/drivers/md/Kconfig
index 9a90e81817c73..c3387d421159d 100644
--- a/drivers/md/Kconfig
+++ b/drivers/md/Kconfig
@@ -671,7 +671,6 @@ config DM_INTEGRITY
 	select DM_BUFIO
 	select CRYPTO
 	select CRYPTO_SKCIPHER
-	select ASYNC_XOR
 	select DM_AUDIT if AUDIT
 	help
 	  This device-mapper target emulates a block device that has
diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index b83bddea03661..480987407d925 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -23,7 +23,6 @@
 #include <crypto/hash.h>
 #include <crypto/skcipher.h>
 #include <crypto/utils.h>
-#include <linux/async_tx.h>
 #include <linux/dm-bufio.h>
 
 #include "dm-audit.h"
@@ -896,7 +895,6 @@ static void complete_journal_op(void *context)
 static void xor_journal(struct dm_integrity_c *ic, bool encrypt, unsigned int section,
 			unsigned int n_sections, struct journal_completion *comp)
 {
-	struct async_submit_ctl submit;
 	size_t n_bytes = (size_t)(n_sections * ic->journal_section_sectors) << SECTOR_SHIFT;
 	unsigned int pl_index, pl_offset, section_index;
 	struct page_list *source_pl, *target_pl;
@@ -913,14 +911,11 @@ static void xor_journal(struct dm_integrity_c *ic, bool encrypt, unsigned int se
 
 	atomic_add(roundup(pl_offset + n_bytes, PAGE_SIZE) >> PAGE_SHIFT, &comp->in_flight);
 
-	init_async_submit(&submit, ASYNC_TX_XOR_ZERO_DST, NULL, complete_journal_op, comp, NULL);
-
 	section_index = pl_index;
 
 	do {
 		size_t this_step;
-		struct page *src_pages[2];
-		struct page *dst_page;
+		void *src0, *src1, *dst;
 
 		while (unlikely(pl_index == section_index)) {
 			unsigned int dummy;
@@ -935,11 +930,16 @@ static void xor_journal(struct dm_integrity_c *ic, bool encrypt, unsigned int se
 		}
 
 		this_step = min(n_bytes, (size_t)PAGE_SIZE - pl_offset);
-		dst_page = target_pl[pl_index].page;
-		src_pages[0] = source_pl[pl_index].page;
-		src_pages[1] = ic->journal_xor[pl_index].page;
 
-		async_xor(dst_page, src_pages, pl_offset, 2, this_step, &submit);
+		/* The journal pages are allocated in lowmem, no kmap needed. */
+		src0 = lowmem_page_address(source_pl[pl_index].page);
+		src1 = lowmem_page_address(ic->journal_xor[pl_index].page);
+		dst  = lowmem_page_address(target_pl[pl_index].page);
+
+		crypto_xor_cpy(dst + pl_offset, src0 + pl_offset,
+			       src1 + pl_offset, this_step);
+
+		complete_journal_op(comp);
 
 		pl_index++;
 		pl_offset = 0;
@@ -947,8 +947,6 @@ static void xor_journal(struct dm_integrity_c *ic, bool encrypt, unsigned int se
 	} while (n_bytes);
 
 	BUG_ON(n_sections);
-
-	async_tx_issue_pending_all();
 }
 
 static void complete_journal_encrypt(void *data, int err)

-- 
2.43.0

