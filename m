Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143013;
	b=lMaDmfEAMjOqilHL1PEfLdwGGEBUvoZv4zj4jicgMOkWmhGAJzddhxhhg4ACge6x2ecy
	 orcYKxbDtqzrrLTj4n7xWf7QQqnuyDRBNBxtfL7yy7zH2YJnNtZ5I1JI5b3WhGEAs+Svu
	 czcRa8UFy2F0IWZYTGsIqFL+Jlucn5lr65uy0Q9N1wZuJHpEkJQYb/p78mPY7IfFYVhRS
	 oSlO3K+vEJXX2l37gyP95m6HfktmMEhoY+nM/ynsaigktvQTUg941+EL0H6lubHo52IfH
	 rjOn+2RtNweJDh/GdUFF3cU+fVkPkFx0KkXrqPrbBxvEhGaN4gc/l3fjOym4Hr2SeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=38URQkGn/MkddlpfxJ5QmVUiZ8euvkHErGnAHgBEbUE=;
	b=N5+aVRyuuxUjzjckYi2dGevaNBvkNxxgvfA9UE8TjiC4W5yhRMR8aRvmPIfG7+DaPwFN
	 11JWoJXya/8Fp3IrrbGeYeaqMvOrTzdcVVXWDsQL9nrxYOEaaZ8zFp1TZUA+b9X47G89d
	 Gx0+YBErxQi2BFP7rg1THbtmRA5zFYHT2lKNP50qGPJYsY5+Z1XE0JLJ4PB4tmsWBhfWn
	 HmvceMJvAhES8B3y6ILB5EEAZwknj3juExcOhm8hNmYwtQB39+VThLDdLBLFcKQv0AlgS
	 LlsLcT7zSPtODaUlRqCk7kRAxwknGgN3a2QTmBNe/+nRBpF9N+sHAd53/y3xDyvacVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BGwWsZ/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1359606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 20:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGwWsZ/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634851F000D9;
	Thu, 24 Dec 2026 20:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798143012;
	bh=38URQkGn/MkddlpfxJ5QmVUiZ8euvkHErGnAHgBEbUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BGwWsZ/DHzxqJCNwFMZBRYWCP7uMRvDrHHx1qB0/qWF8CJrDqEvX1lSkBxI1crca8
	 xhHrAM1gBRfpSAWGhH8eGUdo15YtuUxVMRD3iL8e04ftuXh2FrNZTDxX1YeYHEjkne
	 uWdcIvLIZ8ld84j+3AGb4voVrvc24CR7uTaHXS3UkAmbiRViieMtSXhfPHPW4rmnQB
	 9Gq83alKcGAhgVxx8CyoJ9R+ymMDKU+7VcxAkn53t6HwUgJPUOLEz50hN3jZfBZQdD
	 WVKaupyGRgAqr67t1PZogtBM2sBoefIchQB3Uk/PO3a4Wrbw2cGcvubDocizmI9ZL5
	 9wwNgCHlQkc/Q==
Message-ID: <sashiko-outbox-287666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid10: fix use-after-free of conf when ending IO
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261224195409.1859651-1-omermetekaya0@gmail.com>
References: <20261224195409.1859651-1-omermetekaya0@gmail.com>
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
Date: Thu, 24 Dec 2026 20:10:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: UAF of mddev->active_io after allow_barrier() in
  raid_end_bio_io()
--

commit 7e44bfee30f30a57476bbd463a2ada62c73bf7bf
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

md/raid10: fix use-after-free of conf when ending IO

This commit holds an extra mddev->active_io reference across
bio_endio() and allow_barrier() in raid_end_bio_io(), and moves
rdev_dec_pending() before completing the r10_bio in the read, write,
and discard completion handlers.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 8a3bfd0421d37..b4cc9fea01efc 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -330,7 +330,8 @@ static void reschedule_retry(struct r10bio *r10_bio)
>  static void raid_end_bio_io(struct r10bio *r10_bio)
>  {
>  	struct bio *bio =3D r10_bio->master_bio;
> -	struct r10conf *conf =3D r10_bio->mddev->private;
> +	struct mddev *mddev =3D r10_bio->mddev;
> +	struct r10conf *conf =3D mddev->private;
>  	bool returned =3D true;
> =20
>  	if (!test_and_set_bit(R10BIO_Returned, &r10_bio->state)) {
> @@ -341,14 +342,19 @@ static void raid_end_bio_io(struct r10bio *r10_bio)
> =20
>  	free_r10bio(r10_bio);
> =20
> -	if (!returned)
> +	if (!returned) {
> +		percpu_ref_get(&mddev->active_io);
>  		bio_endio(bio);
> +	}
> =20
>  	/*
>  	 * Wake up any possible resync thread that waits for the device
>  	 * to go idle.
>  	 */
>  	allow_barrier(conf);
> +
> +	if (!returned)
> +		percpu_ref_put(&mddev->active_io);
>  }

[Severity: Medium]
Can calling percpu_ref_put(&mddev->active_io) after allow_barrier(conf)
trigger a use-after-free of mddev when the array is stopped via sysfs?

Unlike the STOP_ARRAY ioctl, writing "clear" to array_state in
array_state_store() calls do_md_stop() without mddev_suspend().  That
path synchronizes only on conf->nr_pending via raid10_quiesce() and
never waits for mddev->active_io to drain.

Once bio_endio(bio) and allow_barrier(conf) have run, do_md_stop() and
the delayed delete path can call percpu_ref_exit(&mddev->active_io)
and kfree(mddev) before percpu_ref_put() executes:

CPU0                                CPU1
raid_end_bio_io()
  percpu_ref_get(&mddev->active_io)
  bio_endio(bio)
  allow_barrier(conf)
                                    array_state_store() /* "clear" */
                                      do_md_stop()
                                        raid10_quiesce()
                                          raise_barrier()
                                      mddev_put()
                                        ...
                                        mddev_free()
                                          percpu_ref_exit(&mddev->active_io)
                                          kfree(mddev)
  percpu_ref_put(&mddev->active_io) <-- use-after-free

Before this patch, bio_endio(bio) dropped the active_io reference
before allow_barrier(conf), so raise_barrier() prevented teardown from
racing with active_io release.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224195409.1859=
651-1-omermetekaya0@gmail.com?part=3D1
