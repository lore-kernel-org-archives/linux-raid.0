Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416013;
	b=Uf5PZgkJS+rx8gfdExcA9+LHyFNkK6+uSgCrKdNeRmdzlr3OdSJq/fEbiW+nqJsGNIsP
	 o982okh74NMcptmot/52qbNuTpALs2TJ4mHXyVrXUrL26+4c77hm2QP9+NO9T6JIsX4JY
	 MHrSOn7o7kxFNrhsdhxbJRRKmGBu+nAsuKKLToAKz/3pEBvVseW0B8zVlC1bVOwZfDDDE
	 KwO62Ryc6stPWYhKSMCS2bK3QM5anxgZuQQ3o4IbLS4Y+kB+C3S5wze6prZB6p0pv+doI
	 ojE/JEi6O28glSfjSTWKqCUjHrG/AnFeEm8xnfwUt1KKaKtjfAMWVc1zex9Uf768o5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mwFNtYHqXFROd+wgJi7EOexOZvIJAvJrhO0f6n95teM=;
	b=zP+Su+VUGmONukF5J2OD1vMlFsvtuoNlbPRmNMlq+RNCBl1SAxCcaC5Lo8UvAkrPi0Y6
	 +2s07cRa+KGiFikWgchUnLFmjXdd5y/hhS40DUHMZlHD1gRwfkK73DoO0db4cLPFrCk1J
	 aZDijr0JOsZbk132lxtFVggRHd1gndXrQNH0dYPYLo2b4GSYIJeTYR6jL2wafCZy+vJt0
	 mgc4yKTZOtx/OUTeuQsEHRVJLASxRXPP6WNTD0iyAmdDGXpDEQAT8PdeMkjbmLIHJN561
	 2qqcHVgHzcsY2sNPXs1g7t+G1s39/6c5fTqjbz4xOypp9HtdMSgbpO/f+N9KlhfFwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ9A5eqY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C7E606D6B7;
	Wed, 16 Dec 2026 10:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ9A5eqY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8C31F00936;
	Wed, 16 Dec 2026 10:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416012;
	bh=mwFNtYHqXFROd+wgJi7EOexOZvIJAvJrhO0f6n95teM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HZ9A5eqY0qbyie5FNcN8ctkN5hDzdQRevUvZvJ8BjvIdMN3I+dHpbuxXVvf7HhtnF
	 ezi7zXTGOpNtfJ6XTr2zDtx6/I0D4syelO7Rr2qTKcgDidwq1mejqjCbpT73EH0ybU
	 FemTIZb93q0Xxr3fA0nhNwYLPVD80Es6NZgrXFl8y8ZWt+7a8yp8lsiajfeEWixLDq
	 nAg5cMCo2seTjKj7RsYjt2Jw4hTJ79zDN1/j7I03dOxtVBoIpFi9O8qMXM6PZSX4Oj
	 LbcLUEXKf4k7xW4u8dyzP781S7b5iGcQ/mk/ny1rVOp5LyVyHA5+XFVRs+hLlAy6r7
	 jZAXmQFP/N8Gg==
Message-ID: <sashiko-outbox-272719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 13/19] dm-raid: add a new helper
 prepare_suspend() in md_personality
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, "Yu
 Kuai" <yukuai3@huawei.com>
In-Reply-To: <1a31a395d1cda6c58f3783645899cd40db2c3b6d.1797408898.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <1a31a395d1cda6c58f3783645899cd40db2c3b6d.1797408898.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:13:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dm-raid: missing returns in raid_message() break frozen and
  idle messages
--

commit 4fd9146674b75b30563108e3a2185acf74bdd0d3
Author: Yu Kuai <yukuai3@huawei.com>

dm-raid: add a new helper prepare_suspend() in md_personality

This commit adds a prepare_suspend() callback to struct md_personality and
wires up raid_presuspend() in dm-raid to invoke it when a reshape has been
interrupted.

Link: https://lore.kernel.org/r/20240305072306.2562024-8-yukuai1@huaweiclou=
d.com

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index 6b383308bf4ce..9ae33c9203384 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c
> @@ -3804,6 +3804,23 @@ static void raid_io_hints(struct dm_target *ti, st=
ruct queue_limits *limits)
>  	limits->io_opt =3D chunk_size_bytes * mddev_data_stripes(rs);
>  }
> =20
> +static void raid_presuspend(struct dm_target *ti)
> +{
> +	struct raid_set *rs =3D ti->private;
> +	struct mddev *mddev =3D &rs->md;
> +
> +	if (!reshape_interrupted(mddev))
> +		return;

[Severity: High]
Does raid_message() fall through after handling "frozen" and "idle",
clearing MD_RECOVERY_FROZEN and returning -EINVAL?

In commit "md/dm-raid: don't call md_reap_sync_thread() directly" earlier
in this series, both branches in raid_message() omit a return 0 after
mddev_unlock(mddev):

drivers/md/dm-raid.c:raid_message() {
	...
	if (!strcasecmp(argv[0], "frozen")) {
		ret =3D mddev_lock(mddev);
		if (ret)
			return ret;

		md_frozen_sync_thread(mddev);
		mddev_unlock(mddev);
	} else if (!strcasecmp(argv[0], "idle")) {
		ret =3D mddev_lock(mddev);
		if (ret)
			return ret;

		md_idle_sync_thread(mddev);
		mddev_unlock(mddev);
	}

	clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
	...
}

Because neither branch returns, a "frozen" message clears
MD_RECOVERY_FROZEN right after md_frozen_sync_thread() sets it, keeping
reshape_interrupted() from seeing the flag, and both "frozen" and "idle"
messages fail with -EINVAL (or -EBUSY if the sync action is not idle).

Returning 0 after mddev_unlock(mddev) in both branches would restore the
expected behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D13
