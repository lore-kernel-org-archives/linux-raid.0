Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090701;
	b=271wlmSU0eyQAGs4UFRg1JJDAW5fmeux5KxVf7nFo9u8eHuitE0GNlIEKyL9gYJeggQO
	 VoFYYMVBMksOtrPkd2gwHXwkB9IcL2ZYbFNe8AmveY7IfFtCDUZ6rOQE0FUVgv4RqtYWP
	 gUCEzXbggUCzDizCWnWQmexutYl7FFNjWcJkvH2ZHppL6VH2Pw4Cs4r4njvQxVMLR1a1J
	 AYqYspoaVJDtdiMaKT2kSVi1vNo9nRu4juZKzi2aFh4/MhFx7gBcNwu4Lh9ZX341gDh/m
	 dB+qMQA9VZh5fBwdAdNQSr5ndkhRPG7UnvGvmuAiTqdLRe5pwZvgE8/kcLnXmeewtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BtP/InDD8Rp5fb7ClYWCc5ecGcmzdmLgljWRS7EBzfA=;
	b=YFQkdqVy7w0rHQRn0c/eEQZZ5/PxarmBDztsEUnqEgXdvuYyIgQlEDCCWlxVcJX/Vj7I
	 p4xSiBCxjSEHwCirDLpyX5XqCOzqT/BG338eeF6vQYZxXJmz5zr/AZRTyZOFRPqw/1pB5
	 BNIgdHAOB9JbhHeMDNB6ofyU9ovCC4/kO9YwvpXWcV1yByalY9RM5SkOmDFfYXFlfITsh
	 q0hlNSq+F93QEDLrov1EmjLNoab0Y1gZjoVzlDNtacRNfrmOmLAXu2AOBk4AJN2dLq6sr
	 DYjVZQs34pb/rHDMDRuaHcpwBeuD/vPsAxJJfDiC41DDd38THUvTxHxGEelzfim0/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsYoM8cX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D651F606A31F
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 05:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsYoM8cX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481771F000D9;
	Thu, 24 Dec 2026 05:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798090701;
	bh=BtP/InDD8Rp5fb7ClYWCc5ecGcmzdmLgljWRS7EBzfA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EsYoM8cXCqI5TIH0Z9Kzry95h7v1XRBJnaJaKBFQMm4s6DBcHLo6uMcrHItnzbt74
	 PVOWsShxSuhm2hYLvTaRO0TvtCRD7IIZloRCeCqP0yvgtQeq0LJtiUzKtYJTBdL8yu
	 tVwW5JJuofvmBNMmF7ROfr2nrNtfiDqE7Yho3Dhx/CFAt6aN0UbPLBkXywDLkCtVnL
	 fE5CTxH4O05brTQHwJZZWBTdctPImVzwlUXhGlg06HTl1ZPWSqKvCAjTAE3yE3LmWl
	 Lq5yglHKt6yuARPFn2VZp9A2cBzymV539XryCTddVcaaYPSewCbngLu9ZInuXnH57l
	 JbqyI/fFjX+hA==
Message-ID: <sashiko-outbox-286899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md/raid1: keep config alive through endio cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261224051359.169491-1-26031212468@stu.xidian.edu.cn>
References: <20261224035514.154938-1-26031212468@stu.xidian.edu.cn>
 <20261224051359.169491-1-26031212468@stu.xidian.edu.cn>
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
Date: Thu, 24 Dec 2026 05:38:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md/raid1: hot-path global atomic RMW on conf->ref in
  raid_end_bio_io()
- [Medium] md/raid1: raid_end_bio_io() drops active_io early and adds
  redundant conf->ref
- [Medium] md/raid1: cacheline false sharing between conf->ref and
  read-mostly fields
--

commit 51a345acd8d19ef81df2c97ac977ba10af235cba
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

md/raid1: keep config alive through endio cleanup

This commit adds a reference count and completion to struct r1conf so
raid1_free() waits for in-flight raid_end_bio_io() cleanup, and takes an
extra mddev->active_io reference for write-behind I/Os until r1bio cleanup.

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 95f2d78e434ec..60b3c7aad9fd1 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -318,38 +317,55 @@ static void reschedule_retry(struct r1bio *r1_bio)

[ ... ]

> -static void raid_end_bio_io(struct r1bio *r1_bio)
> +static void raid_end_bio_io(struct r1bio *r1_bio, struct md_rdev *rdev)
>  {
> +	struct mddev *mddev =3D r1_bio->mddev;
>  	struct bio *bio =3D r1_bio->master_bio;
> -	struct r1conf *conf =3D r1_bio->mddev->private;
> +	struct r1conf *conf =3D mddev->private;
>  	sector_t sector =3D r1_bio->sector;
> +	bool behind =3D test_bit(R1BIO_BehindIO, &r1_bio->state);
> +	bool uptodate =3D test_bit(R1BIO_Uptodate, &r1_bio->state);
> +	bool returned;
> +
> +	/* Keep conf alive if completing the master bio lets the array stop. */
> +	refcount_inc(&conf->ref);

[Severity: High]
Will the global atomic updates to conf->ref regress multi-core I/O
scalability?

raid_end_bio_io() runs on every read and write completion (via
raid1_end_read_request() and r1_bio_write_done()), adding two array-wide
atomic RMWs per I/O.  On multi-queue workloads with completions across CPUs,
this bounces conf->ref's cacheline and serializes completions.

Extending mddev->active_io across endio cleanup (or using a percpu_ref)
avoids global atomic contention on the hot path.

[ ... ]

> +	/*
> +	 * End the bitmap accounting before allow_barrier() wakes quiesce
> +	 * callers. The conf reference above protects the cleanup below if
> +	 * completing the master bio lets a suspend path free mddev->private.
> +	 */
> +	if (!returned)
> +		call_bio_endio(bio, uptodate);
> =20
> -	free_r1bio(r1_bio);
> +	free_r1bio(conf, r1_bio);
> +	if (behind)
> +		percpu_ref_put(&mddev->active_io);
>  	/*
>  	 * Wake up any possible resync thread that waits for the device
>  	 * to go idle.  All I/Os, even write-behind writes, are done.
>  	 */
>  	allow_barrier(conf, sector);
> +	r1conf_put(conf);
>  }

[Severity: Medium]
Does dropping mddev->active_io before free_r1bio() and allow_barrier() break
mddev_suspend()'s contract?

mddev_suspend() waits only for percpu_ref_is_zero(&mddev->active_io) to
ensure all requests are finished.  Here call_bio_endio() drops active_io via
md_end_clone_io() before free_r1bio() and allow_barrier(), and write-behind
drops its extra reference before allow_barrier().

Because only raid1_free() waits on conf->ref_done, other mddev_suspend()
callers such as serialize_policy_store() can proceed while free_r1bio() is
still freeing bios into mddev->bio_set and conf->nr_pending is non-zero.

Keeping mddev->active_io held until after allow_barrier() (including across
handle_read_error()) would preserve bitmap completion before allow_barrier(=
),
satisfy mddev_suspend() for all callers, and eliminate conf->ref and
conf->ref_done.

[ ... ]

> diff --git a/drivers/md/raid1.h b/drivers/md/raid1.h
> index c98d43a7ae993..13f422471eb09 100644
> --- a/drivers/md/raid1.h
> +++ b/drivers/md/raid1.h
> @@ -50,6 +53,8 @@ struct raid1_info {
>  };
> =20
>  struct r1conf {
> +	refcount_t		ref;
> +	struct completion	ref_done;
>  	struct mddev		*mddev;
>  	struct raid1_info	*mirrors;	/* twice 'raid_disks' to
>  						 * allow for replacements.

[Severity: Medium]
Does prepending ref and ref_done to struct r1conf introduce cacheline false
sharing with the read-mostly fields that follow?

On 64-bit SMP, ref and ref_done put conf->ref in the same 64-byte cacheline
as mddev, mirrors, raid_disks, and nonrot_disks, which are read-mostly on
normal I/O.  Every completion now dirties that cacheline twice, invalidating
those fields on CPUs running choose_best_rdev() and raid1_write_request().

If conf->ref is kept, placing it in a separate cacheline from the
read-mostly fields avoids this false sharing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224051359.1694=
91-1-26031212468@stu.xidian.edu.cn?part=3D1
