Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417174;
	b=zkcYBqwN2KvshagDeVyqkxKQCgmoo82vnw2W9c7Pz1mJ7Z7SnOE5JEp0Y+kWNrl5NDm+
	 Az263GBYFFYo3ecW+vf9q5+XQmt+MX+X+C5Lz4K3q0ZVRI7+N/Ut77o4k8K9W95KVLOdk
	 DdB8ma74ihMFJGSEfqIudCvzTAh5lGNIV1rJDjgA0I0vmah0HEKUhvi2JW7rjBT15mm0c
	 cQBVH5QL6UpxQHlX1zslDxpK6DlVA4OPLkZfyMH0XEpiXscaVhqwgq0kx6gXmKW8ar5y6
	 qqgcdEVZgd2OWj/so5rffNmWopD19162SyNK0EAmSZiHDUBDnm9spaM8nLl1Sz0aZtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ZbCtAuaNO5CrIqEFIp+QkESL8ByWC2iormUrF3/a50=;
	b=ZEDT+tcPfIaQTvniVCWu0Y68vp6PpZkNWpKPUhVGNBhHwdzmyce3mZieHb63HrdmwJZ0
	 6SEAR794hkxzRFn6AkaS/psknRLbjDXBUfQrtxMxtjdKs+qFpRmZ+vYh+I633oiDxs4J3
	 MSzvQQArzwQM6m7NVxvzgq5gkt0VqqoV36i2xta4jjIi5kOzA4iUi2Gi/4BZZk/MZnhTY
	 8qljMXXkTzcWXMcERPMgU5LFWhsYCRn2FXiF3y0ulACOx881kXjTqTW7Bsm/EmPwv8WJt
	 XTnoHcuilmL46OI6/D142QyYkUn1eel/HZ+ze2KrBkbY8x/px6m5VOIocbo2cFNJy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOcq1GRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355D9606A32D;
	Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOcq1GRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2474A1F00936;
	Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417173;
	bh=2ZbCtAuaNO5CrIqEFIp+QkESL8ByWC2iormUrF3/a50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nOcq1GRkn2whwkAN9uKJP75BRF22w+9/Q62qfzT3EG8cu8m0Gmt+y0AL3iXiLrsWe
	 ch2HIq0zCpUZHeX7bmqL8p+GdG7IISfNSqzcRlXZI0AGlj4by4NLvW55+ogPFWixOk
	 QH4fMcMHWsthAu9SR1PmteXqoBOnXuBzR3oIgimdhxcvYtuRShSw9RzbnlHeTg5Rf3
	 tdZ0E+AUE52zv71sEEUUGMoEuBatLfIkiy7IBFsSTfsBzAa9IjMmPHfk1Z9C0yiths
	 JLbXacL/6L5WW6yODaKN+mebdcqkjPhjwY/dxFgo3j36RYTC66blUInk93oZJX6cpc
	 eaJ5V2YPJ5uqQ==
Message-ID: <sashiko-outbox-272766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 16/19] md: wake raid456 reshape waiters before
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev
In-Reply-To: <aceb377b3045b2bbc6f439e699544d72e3f6c341.1797408898.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <aceb377b3045b2bbc6f439e699544d72e3f6c341.1797408898.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:32:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md: md_submit_flush_data() warns and fails flush writes during
  frozen reshape
- [Medium] md: suspend wakes shared wait_for_overlap and misclassifies
  overlap IOs
--

commit e680990505015c813a135ea80afdfeba32643908
Author: Yu Kuai <yukuai@fnnas.com>

md: wake raid456 reshape waiters before suspend

This commit calls mddev->pers->prepare_suspend() from mddev_suspend() and
__mddev_suspend() when reshape_interrupted(mddev) is true, so raid456 IOs
sleeping on conf->wait_for_overlap wake up and release their active_io
reference during suspend.

Link: https://lore.kernel.org/linux-raid/20260327140729.2030564-1-yukuai@fn=
nas.com/

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 086686baf1a6f..804fd36605657 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -466,6 +466,16 @@ void mddev_suspend(struct mddev *mddev)
>  	set_bit(MD_ALLOW_SB_UPDATE, &mddev->flags);
>  	percpu_ref_kill(&mddev->active_io);
> =20
> +	/*
> +	 * RAID456 IO can sleep in wait_for_overlap while still holding an
> +	 * active_io reference. If reshape is already interrupted or frozen,
> +	 * wake those waiters so they can abort and drop the reference instead
> +	 * of deadlocking suspend.
> +	 */
> +	if (mddev->pers && mddev->pers->prepare_suspend &&
> +	    reshape_interrupted(mddev))
> +		mddev->pers->prepare_suspend(mddev);
> +
>  	wait_event(mddev->sb_wait, percpu_ref_is_zero(&mddev->active_io));

[Severity: High]
Can waking wait_for_overlap here (and in __mddev_suspend()) cause
md_submit_flush_data() to warn and fail non-empty REQ_PREFLUSH writes
with -EIO?

On 6.6 without a raid5 journal or PPL, a non-empty flush write (such as a
filesystem journal commit) is resubmitted directly from
md_submit_flush_data(), which assumes make_request() never returns false
for normal MD arrays:

drivers/md/md.c:md_submit_flush_data() {
    ...
		if (WARN_ON_ONCE(!mddev->pers->make_request(mddev, bio)))
			bio_io_error(bio);;
    ...
}

When raid5_prepare_suspend() wakes that bio while reshape is interrupted,
raid5_make_request() returns false on STRIPE_WAIT_RESHAPE, triggering
WARN_ON_ONCE and failing the write with -EIO (which can abort a
filesystem journal).

Unlike upstream, 6.6 still uses md_submit_flush_data(), so it would need
to retry the bio after suspend rather than failing it on a false return.

[Severity: Medium]
Does calling raid5_prepare_suspend() on 6.6 also wake and misclassify
unrelated non-reshape overlapping IOs on conf->wait_for_overlap?

Unlike upstream, where ordinary stripe overlaps wait on R5_Overlap and
return STRIPE_RETRY, 6.6 shares conf->wait_for_overlap and
STRIPE_SCHEDULE_AND_RETRY between STRIPE_EXPANDING and ordinary
!add_all_stripe_bios() overlaps:

drivers/md/raid5.c:make_stripe_request() {
    ...
	if (test_bit(STRIPE_EXPANDING, &sh->state) ||
	    !add_all_stripe_bios(conf, ctx, sh, bi, rw, previous)) {
		md_wakeup_thread(mddev->thread);
		ret =3D STRIPE_SCHEDULE_AND_RETRY;
		goto out_release;
	}
    ...
out:
	if (ret =3D=3D STRIPE_SCHEDULE_AND_RETRY && reshape_interrupted(mddev)) {
		bi->bi_status =3D BLK_STS_RESOURCE;
		ret =3D STRIPE_WAIT_RESHAPE;
    ...
}

When suspend wakes conf->wait_for_overlap during a frozen reshape, an
overlapping IO outside the reshape window is converted to
STRIPE_WAIT_RESHAPE, logs a false reshape error, aborts its cloned bio,
and returns false to md_handle_request().

After resume, md_handle_request() retries immediately via
goto check_suspended without sleeping, busy-spinning until the peer IO
completes.  Separating !add_all_stripe_bios() from the
STRIPE_WAIT_RESHAPE conversion would avoid misclassifying overlap waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D16
