Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698300;
	b=3xGAYE/U04J23rhOHDkQlsUnLecQFT+Ik08+8vJdN73NOpKxuhB8HEflX/hPLfFY7Rj9
	 l+X14U3Uj6SjoNIlKTg7CqFIqYHaI4VMCgxkUT+UA5QOxbyJaDxICqiDQffiIAJE4ogFg
	 7XF/RvI5tW8PFWu/TNQxBlEvpHc5QZbcFtYUhTahq6oo30hbIqJwYzSsvP4Ho6JvDJ/sE
	 8pKWD27vmNuRb/zRNlHts6+8QruMm7V1kEF4pIQFHVbK2flWOSOykucEKtL4TEFqwTyLz
	 w1EtXh+Mpyr0SGIQcLkXPTFe3sqRrusScRJ3+zrLf0lsJ/Y2V9Qku3Cg5AxDXBeKHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698300;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Subject:X-Lms-Return-Path:Received:
	 From:Message-Id:Mime-Version:In-Reply-To:Content-Transfer-Encoding:
	 User-Agent:Content-Type:X-Original-From:Reply-To:Date:References;
	bh=HKhnOSrEZqEdK2A5nEkbQtBk0Zk4yhM+DeADEWO79Ts=;
	b=f34Huy7AgNYD9J7QeeeULJP4tZD/SpOCwAc2ddPFHe4VLXVvJnQhRLeZGQqOEQFt0F1e
	 Nwl5G0DyrX5WmIDwLx5l5TWyNJGXafGGyPvOVlybdlmFn81DGpRxBP5L3IbquaRQndnNA
	 xmaN+LGTu24Wjqq6/jLOdIf/HPeN3GKKpCCEN9RYY/HEg+Vj59vT/4CzLJXnyZHO98lWT
	 tAcokoUeS1PSSzH3QJ6yd4Q+UoSJ+M6UG3tXJU3YjRnd0lgkh/bJCMjEDo35D72QJwusb
	 WGwunDQPN20miILbVzEaySCD52XolefhbKLiMnCSprQOrfWko9roTcaElvl4sXM1zVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=Qtp2PwJg;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47043606A32D
	for <linux-raid@vger.kernel.org>; Tue,  8 Dec 2026 02:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47043606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=Qtp2PwJg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796698288;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=HKhnOSrEZqEdK2A5nEkbQtBk0Zk4yhM+DeADEWO79Ts=;
 b=Qtp2PwJgpUHs/jh28p4B3oTGkphvpGQqzQAkiYZ9fYHpOGadb3i6eQW/mYzxdhY0mbt88U
 C4BHzfp5MK6z/zt/RnGyQ1pnrtNRPZ3kyx0AGE2kiQeKbmCRlGdI8acyDhOackyauMTNTK
 PV54V4rNyKmlORQhKzYbO7QABXWf1ezyYwigZPw7A0ifq5JQNmL4qCETOP5QqtZon7FTfv
 e8pLwYi1mgZimOIX3saIUv6Cguat8hthGoYQgOLCrPgXlDZ2cXQMjortuTavvFl6PYzJNh
 BxN/bV5y6V4c51UbgR/WNRPkErDx5CYFF3NnNjUxTdgy4eLn9cTW1MKQfiZi8A==
To: <sashiko-reviews@lists.linux.dev>, "Kyuwon Cho" <kyuwoncho18@gmail.com>, 
	"yu kuai" <yukuai@fygo.io>
Cc: <linux-raid@vger.kernel.org>
Subject: Re: [PATCH v3] md: reject inconsistent reshape state during assembly
X-Lms-Return-Path: <lba+26b1770b0+b15933+vger.kernel.org+yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 02:51:27 +0000
From: "yu kuai" <yukuai@fygo.io>
Message-Id: <498c353d-0314-41fb-a36d-334b68999b72@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <sashiko-outbox-252155@kernel.org>
Content-Transfer-Encoding: quoted-printable
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
X-Original-From: yu kuai <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Date: Tue, 8 Dec 2026 10:51:24 +0800
References: <179643369147.1996725.14454060339934285854@gmail.com> <sashiko-outbox-252155@kernel.org>

Hi,

=E5=9C=A8 2026/12/6 13:03, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] md: Fixes trailer cites ba1b41b6b4e3 instead of f67055780caa
> --
>
> commit d43e112cbe49427a0afdd161f5effdf4bbe6470e
> Author: Kyuwon Cho <kyuwoncho18@gmail.com>
>
>> md: reject inconsistent reshape state during assembly
>>
>> slot_store() permits a slot below raid_disks + delta_disks while a
>> reshape prepares additional slots. The v0.90 and v1.x validators can
>> copy a nonzero delta_disks from a superblock whose reshape_position is
>> MaxSector. The stale delta lets slot_store() pass an out-of-range slot
>> to a personality whose table was allocated for raid_disks only.
>>
>> KASAN reports:
>>
>>    BUG: KASAN: slab-out-of-bounds in raid10_add_disk (drivers/md/raid10.=
c:2106)
>>    Call Trace:
>>     raid10_add_disk (drivers/md/raid10.c:2106)
>>     slot_store (drivers/md/md.c:3370)
>>     rdev_attr_store (drivers/md/md.c:3788)
>>
>> Validate each metadata format's raw reshape state while loading the
>> superblock, before it can be copied into rdev or mddev. Reject zero-disk
>> v1.x metadata and inactive reshape state that carries changed geometry,
>> direction, or data-offset fields.
>>
>> Fixes: ba1b41b6b4e3 ("md: range check slot number when manually adding a=
 spare.")
>> Closes: https://lore.kernel.org/linux-raid/179489219553.3099317.54035572=
98223708081@gmail.com/
>> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> [Severity: Low]
> Should the Fixes tag cite f67055780caa ("[PATCH] md: Checkpoint and allow
> restart of raid5 reshape") instead of ba1b41b6b4e3 ("md: range check slot
> number when manually adding a spare.")?
>
> Before that commit, the active-array branch of slot_store() calling
> pers->hot_add_disk() -> raid10_add_disk() had no upper-bound check on slo=
t
> at all.  It narrowed the active-array range and only relaxed the check in
> the inactive-array branch, which does not call hot_add_disk().
>
> This patch does not touch slot_store(); it validates inactive reshape
> metadata in super_90_load() and super_1_load() before super_90_validate()
> and super_1_validate() copy it, which is behavior introduced by
> f67055780caa ("[PATCH] md: Checkpoint and allow restart of raid5 reshape"=
).
This make sense, apply with the new fixtag.
>
--=20
Thanks,
Kuai
