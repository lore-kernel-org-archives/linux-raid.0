Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416305;
	b=Zy1fIalFM2bqg3llGmj4eqcYeCGv4ql7/LoVaD7IXm2a3wuNAARpkJ4SwwIGKfNWpKtK
	 qrU7VaaQ4BYAHXIpU15Wguv41sMK4L4T7mFdl0inWKnxUKPEZ4Vp0zn4rqIpd2zBhFbBq
	 CwAJrjxZTQObpalXhMKTHqqjTVxUJuXJlJkW9Kspp39FynfPFnQdJ3T2VmNnJbVrQUGib
	 CIxTwHhJoPOTgqg99E2CtIKPRh/eFo/72HMUvgokNXD6rtKEH2P/swPM+GqUe9eRRmzX5
	 EIl3bHYZsVU0pZWXGrRG4+2IrKvFoJ79bGrUiymaIKcOCmzUZTUfgv7qiJTWEn7FIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qRV77vitferPRz35j9kfXTz1S9aGDdTRX7p/jJrLQ/Q=;
	b=Fd5o5eGZ/A3Gv7wMVSp9SQFH5JRijVuZdjeLW414aVrsxCIL+0rGp0owhba1NhhjCRyL
	 a6CRMubnvAORaB/T/wq9/AJeyOCrrAqJMVhefp9jRyhN7SAO7qRppcb2YapZ5HuktTuft
	 qhi4XPFSQ+yjgb1jYNeBWsezPhDFDIUBqAdW3Q20jL508414ELRuO4dCSVLjIhEUdSjeN
	 y0Y5AEoxWkODDOCmST0aXuBPI2QK8vNaR3pbMuG5JEU2h0aRjkv5F082ajcULsxm11pak
	 chKkI2QcK9Gqye6zFj2f1jVLd28NwbhM8nrwGlSqcEmsWwoFqicqqF/8NHMAdf7frGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNHC3U+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2A9606A31F;
	Wed, 16 Dec 2026 10:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNHC3U+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB7E1F00936;
	Wed, 16 Dec 2026 10:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416305;
	bh=qRV77vitferPRz35j9kfXTz1S9aGDdTRX7p/jJrLQ/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UNHC3U+IOXbMJT+Cp0PJ6byqynNII0J8IAYYtsOB0P7fmvTvrLjk2Kb0e399Q+qgf
	 KIQnEGlvOZnpsY6DTVsW7CYiiRtk/WySFaSx+Jte7j26BC5llPkbgR1hLe/14LVfKx
	 IxuIGk7oWgKokYXm3NCYa9qpp8kUCale6bOmgXJhH4+m2Owu3JAgaTmQODBXTkiu0F
	 DxrYe/obZK+sEG+tTiv4wtHqJyNal3qqcNqO6LjEUWhublDloVaBAgLPAkUqnEq+R9
	 TNZVq8iD89H4dJT+uQS68379Tk3IewNfgGqutd8pet74zcYhFWNsMahY/Y9bRos0B5
	 yyHckwXfXbedA==
Message-ID: <sashiko-outbox-272731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 12/19] md/dm-raid: don't call
 md_reap_sync_thread() directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, "Yu
 Kuai" <yukuai3@huawei.com>
In-Reply-To: <8e961e211e6ee3f0222576ef35eda0a26a591cd2.1797408898.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <8e961e211e6ee3f0222576ef35eda0a26a591cd2.1797408898.git.yunye.zhao@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:18:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dm-raid: frozen and idle messages fall through in
  raid_message()
--

commit 1ac81ca751cb946f0cf0a481483eb5b37c02c946
Author: Yu Kuai <yukuai3@huawei.com>

md/dm-raid: don't call md_reap_sync_thread() directly

This commit replaces the direct md_reap_sync_thread() call in
raid_message() with md_frozen_sync_thread() and md_idle_sync_thread()
under mddev_lock().

Link: https://lore.kernel.org/r/20240305072306.2562024-7-yukuai1@huaweiclou=
d.com

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index f228b46791380..6b383308bf4ce 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c

[ ... ]

> @@ -3727,17 +3728,24 @@ static int raid_message(struct dm_target *ti, uns=
igned int argc, char **argv,
>  	if (test_bit(RT_FLAG_RS_SUSPENDED, &rs->runtime_flags))
>  		return -EBUSY;
> =20
> -	if (!strcasecmp(argv[0], "frozen"))
> -		set_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
> -	else
> -		clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
> +	if (!strcasecmp(argv[0], "frozen")) {
> +		ret =3D mddev_lock(mddev);
> +		if (ret)
> +			return ret;
> =20
> -	if (!strcasecmp(argv[0], "idle") || !strcasecmp(argv[0], "frozen")) {
> -		if (mddev->sync_thread) {
> -			set_bit(MD_RECOVERY_INTR, &mddev->recovery);
> -			md_reap_sync_thread(mddev);
> -		}
> -	} else if (decipher_sync_action(mddev, mddev->recovery) !=3D st_idle)
> +		md_frozen_sync_thread(mddev);
> +		mddev_unlock(mddev);
> +	} else if (!strcasecmp(argv[0], "idle")) {
> +		ret =3D mddev_lock(mddev);
> +		if (ret)
> +			return ret;
> +
> +		md_idle_sync_thread(mddev);
> +		mddev_unlock(mddev);
> +	}
> +
> +	clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
> +	if (decipher_sync_action(mddev, mddev->recovery) !=3D st_idle)
>  		return -EBUSY;
>  	else if (!strcasecmp(argv[0], "resync"))
>  		; /* MD_RECOVERY_NEEDED set below */

[Severity: High]
Do the "frozen" and "idle" branches fall through into
clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery) and the remaining
message checks?

Neither branch returns or chains with an else clause.  For "frozen",
this clears MD_RECOVERY_FROZEN right after md_frozen_sync_thread() set
it, undoing the freeze.  Both "frozen" and "idle" then fall into the
remaining checks and return -EBUSY or -EINVAL instead of 0.

Upstream commit cd32b27a66db ("md/dm-raid: don't call
md_reap_sync_thread() directly") has the same fallthrough, so this
should be fixed upstream and backported together with the fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D12
