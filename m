Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205945;
	b=K8W+QebgMO22mb3c6vpe2+Q6SKYhp9ONdR6ouuPEd/h1/FbROulO9XxNHmRiFHOT8MDR
	 lV6ko7JFsQuW2SBKZDB/lvFn8AcNaap51GA6XTZbtVLuT6zlZMNCTesUhpq8P2/DFPoWu
	 97e7K5foFuNG3Wcv5BGPwC35k4Ml4TXBFgmi9Jw/BBIKMo18C3sDjzCrYydmb48DkaCxB
	 q5R43NU5LQrSoDtW2wb+VGzeWXBiz/pMyI8eOkxD/YxUh08es3+9t0bMHTtkBs2j4cs+O
	 1Q2h9ixo+GISXz9/ZaPXaVuWiQKwsoa+tF/W0xRwgH73kIjU1PplaUPajs3RKy7xfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kJZ04Bb3Ux6WWSVXV4lC2ctfU2twN3+b3fVf9ibyRP0=;
	b=Ge/ZNhbNsnZkkAWDqDwbH8eay0UH9/xV2/ICtz2YDyrFKW6EW6MCBnfSYWU5SpxAtr8U
	 AaxJaNCQjRNf/1gWq4xykwrhRrnVPCaJf7Pp1UPOXHtrQsWuH+jJ5T1mvps/Y3uqMemsW
	 H1GZdxfbESo8Yr9u1uZBpOw9dxvpLI6ZriuEp2cqYAUNq59RnOmHGQMXiDGUTyVBaSTNq
	 qjjaPRKRFbIIx3vCHxvV3YU2ur5J0+FlP+H/L2zrQ9wP2A/F20MYOvqTufj0OU7aIXrrk
	 lNIigXyYm2cGQGbKlKXPw+EoQpx7NI/RXaZvaLIM+sjhhTUDJqV43oKyOI0Mf3shgTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gbmGL/w8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEF1606A31D
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 23:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbmGL/w8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551791F00936;
	Sun, 13 Dec 2026 23:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205944;
	bh=kJZ04Bb3Ux6WWSVXV4lC2ctfU2twN3+b3fVf9ibyRP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gbmGL/w8vkpj7cD790ohI8QpjE3NyT9AKJ48giFJeozINEbVnDpN2d7KAhfQPMu31
	 sQeRQBtp4BMJL28zHlQUrzv7OS/vzHWCf+Ppfctf+VIkNGHonw+iR091WY+lqDtxV7
	 1VXEmFR+EWRNsd5ridXrfxHFSB4Sabmj1aVSTTYbKWv3jgI9dByDCYvHt9VtcNSJpy
	 KtlIAR0v4cmKYF6eOJi+ANTt1Lz+D2LD0bTTo7zGsGJ17BzFBGRZ7UtuRc88sEGY0y
	 2Hp8CYu01QjKmVvybJA7nRDdTcH6/Ln24rmTvD8G0VjteSxPXyr2U4iiU3PUvTxC9E
	 aPirxQQZFAalQ==
Message-ID: <sashiko-outbox-267458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] md/raid10: mark a row bad on a recovering member
 when no copy is valid
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261213233835.1407453-4-mc@raidlab.org>
References: <20261213233835.1407453-1-mc@raidlab.org>
 <20261213233835.1407453-4-mc@raidlab.org>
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
Date: Sun, 13 Dec 2026 23:52:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md/raid10: sync_request_write() marks recovered sectors bad
  on overlap
- [Medium] md/raid10: sync_request_write() marks full 64 KiB resync bio
  bad without retry
- [Medium] md/raid10: unlocked Faulty/In_sync check in
  sync_request_write() races raid10_error()
--

commit 2c9019183f52fb2a1778e230298a4fb80281bf30
Author: Miroslav Cimerman <mc@raidlab.org>

md/raid10: mark a row bad on a recovering member when no copy is valid

When sync_request_write() cannot find any valid readable copy of a row
during resync, this commit marks the row as bad blocks on each non-faulty
recovering member that was read.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index fc5378a8e8505..c07cfa55dcc08 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -2337,8 +2337,26 @@ static void sync_request_write(struct mddev *mddev=
, struct r10bio *r10_bio)
>  		    sync_copy_valid(conf, r10_bio, i))
>  			break;
> =20
> -	if (i =3D=3D conf->copies)
> +	if (i =3D=3D conf->copies) {
> +		/*
> +		 * No valid copy could be read. Mark the row bad on a member
> +		 * that is not Faulty and not recovered here, like
> +		 * fix_recovery_read_error().
> +		 */
> +		for (i =3D 0; i < conf->copies; i++) {
> +			struct md_rdev *rdev;
> +
> +			if (r10_bio->devs[i].bio->bi_end_io !=3D end_sync_read)
> +				continue;
> +			rdev =3D conf->mirrors[r10_bio->devs[i].devnum].rdev;
> +			if (test_bit(Faulty, &rdev->flags) ||
> +			    sync_copy_valid(conf, r10_bio, i))
> +				continue;
> +			rdev_set_badblocks(rdev, r10_bio->devs[i].addr,
> +					   r10_bio->sectors, 0);

[Severity: Medium]
Can rdev_set_badblocks() mark already-recovered sectors as bad when a resync
bio straddles rdev->recovery_offset?

rdev->recovery_offset can be unaligned to the 64 KiB resync I/O size because
raid10_sync_request() clamps max_sync to badblock boundaries during prior
recovery, and resync bios are not split at rdev->recovery_offset.

When addr < rdev->recovery_offset < addr + sectors, sync_copy_valid()
returns false and the whole range is marked bad even though
[addr, rdev->recovery_offset) already holds valid data.  If the surviving
In_sync copy is unreadable there, this hides the only readable copy.

Clamping the badblock start to max(addr, rdev->recovery_offset) and
adjusting the sector count would preserve the recovered prefix.

[Severity: Medium]
Should this retry reads at PAGE_SIZE granularity before marking the entire
resync bio bad?

raid10_sync_request() issues resync bios up to RESYNC_PAGES (64 KiB), so a
single bad sector on the only valid copy fails the whole bio.  Unlike
fix_recovery_read_error(), which retries per-page with sync_page_io() and
copies readable pages, this marks all r10_bio->sectors bad at once.

Once resync finishes and clears conf->fullsync, a later bitmap-less recovery
skips the row and marks the recovering member In_sync with up to 60 KiB of
healthy data permanently marked bad, losing redundancy if the surviving copy
later fails.

[Severity: Medium]
Does checking Faulty and sync_copy_valid() without conf->device_lock race
with raid10_error()?

raid10_error() holds conf->device_lock while clearing In_sync before setting
Faulty.  Because sync_request_write() runs unlocked, an In_sync member
(whose recovery_offset is 0) failing concurrently via raid10_error() can be
observed in the transient (!Faulty, !In_sync) state:

CPU0                              CPU1
raid10_error()                    sync_request_write()
  spin_lock_irqsave(&device_lock)
  test_and_clear_bit(In_sync)
                                    test_bit(Faulty) =3D=3D 0
                                    sync_copy_valid() -> false
                                    rdev_set_badblocks()
                                      test_bit(Faulty) =3D=3D 0
                                      badblocks_set()  <-- marks failing rd=
ev
  set_bit(Faulty)
  spin_unlock_irqrestore(...)

This misclassifies the failing In_sync disk as recovering and records
unacknowledged bad blocks on it, triggering superblock updates and
sysfs_unack_badblocks notifications that can deadlock external metadata
daemons removing the faulty device.

Holding conf->device_lock across the Faulty and sync_copy_valid() checks
and dropping it before calling rdev_set_badblocks() (which may call
md_error()) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233835.1407=
453-1-mc@raidlab.org?part=3D3
