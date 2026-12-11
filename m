Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966665;
	b=0vg8edUjsHmQvbcz7ftHHPzAMka05/g5Ibtn+siQcGt6d56dN+6ayKWi42PLJWpDGXuv
	 9iG8zCC6lgjM6lWN9KGFnTgwd+ZUPFsaLVCuE1obSffjNOOxkVDhm84TwUaBb7eHQs8uw
	 eAdDRzfF9LgXcVnHX11UOyhv460nl6XZ2lRKxsOnpZsmcZLK+K961vOqtHZItqQV92QtM
	 J4woaDvDkTBYx8tZBw6SFdAApFApJttDAybfUfZZMolScul3s3aSUrzr4G7xlJA5aqCi9
	 Hz0cZOxV1cxypu4naTqV3EDZ7aozj8MbKm0xIg3OqUWQtN094iPnXaTjEf2/nmhPg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966665;
	h=DMARC-Filter:DKIM-Signature:References:Reply-To:Message-Id:
	 X-Original-From:X-Lms-Return-Path:Content-Transfer-Encoding:
	 Mime-Version:Received:In-Reply-To:Content-Type:Cc:User-Agent:To:From:
	 Subject:Date;
	bh=bgCQnN9dqyk1asD5fe3HRN3Waq6fm3kH1HlYmLKvBLs=;
	b=aOeRC50CMi3yiJVp0zmVFc+Dfx6ZSv6lQkKcuTRlBMqV8BLx0oMkP6aGjIux2B1XJRWf
	 GlYSVCgo8oohoGhMre3FXLWsYb0kiPl3fanmu8h7iiKSsWwDGR4YKvTY+cXYxGKKr2nGR
	 cGYGuj9t9CU2i5DGu+J8pajdzCwHmM/Yaet1DRXOK1Z6kSrpV2JEj1eOCjFj9LtInhLo+
	 KGkbJwFWSuPhsWI3yiTouyeFMG8gSVPBvgOaFHGSIrDZoWq6DZ0IaII+rMHwCn2/ppjxU
	 CTS01Sz6VMaVGc027Cf5D0NV3Ui/r8Sl3bxRza88Ik/11trBKc4IyWKaClCOC2hYe2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=XP1zo4nZ;
	arc=none smtp.remote-ip=209.127.231.41
Received: from va-2-41.ptr.blmpb.com (va-2-41.ptr.blmpb.com [209.127.231.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F145E606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 05:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F145E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=XP1zo4nZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796966660; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=bgCQnN9dqyk1asD5fe3HRN3Waq6fm3kH1HlYmLKvBLs=;
 b=XP1zo4nZnaUUnWBEayfi+elDt6KUW/NuorZh5luny54zI9jXsm6Emf3BkB6q17jwCxlJ++
 WQ8Ox2ufJ5CRG6YMBEwTIKUUMRfEHinljkVQ0l1GsKYJdSjUlkByyNNSu4BhyQwWC8tGEq
 Aor36FldLoRGOch1IlFTwHak1q8UfGgaAhb3DaV80ke0+bN8RO1M/R1Tot0Gjql61M16U9
 Sx5cHpmqBfpvJ7VbPYpd4lefL58c44MUia3J5AGNdV64Fp5G0zBDVuj3L50rwb8nkW/tbT
 P/VxkrrXyh/2wf7uWVrsX0Ay1Qud1U63Z4nDoD5MaOJatYtHpJ+2sYcsW27sQQ==
References: <20261210082448.389528-1-yoshinori.sato@nifty.com> <20261210082448.389528-2-yoshinori.sato@nifty.com>
Reply-To: yukuai@fygo.io
Message-Id: <f28bef32-8247-4b5f-ab04-5fe4f464e09b@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b1b8903+2dfe16+vger.kernel.org+yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 05:24:19 +0000
In-Reply-To: <20261210082448.389528-2-yoshinori.sato@nifty.com>
Content-Type: text/plain; charset=UTF-8
Cc: <song@kernel.org>, <xiao@kernel.org>, <yo-satoh@sios.com>
User-Agent: Mozilla Thunderbird
To: "Yoshinori Sato" <yoshinori.sato@nifty.com>, 
	<linux-raid@vger.kernel.org>, "yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [RFC PATCH 1/1] md/bitmap: allow the write-intent bitmap to live on a separate block device
Date: Fri, 11 Dec 2026 13:24:15 +0800

Hi,

=E5=9C=A8 2026/12/10 16:24, Yoshinori Sato =E5=86=99=E9=81=93:
> Historically the bitmap could be stored in a file (SET_BITMAP_FILE, now
> removed) or next to the array superblocks.  Add a third option: a
> dedicated block device, selected by writing "dev:MAJ:MIN" to
> md/bitmap/location, or "MAJ:MIN" to the new md/bitmap_dev attribute
> before the array is started.

You don't explain why to do this. Why not just mount the block device and p=
ass in
a file?

--=20
Thanks,
Kuai
