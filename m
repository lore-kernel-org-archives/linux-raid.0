Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894075;
	b=d9LFow3YAPvjWd0fG4iaNdkKIKad6YPNFYiMK25WIwq8dVs380PJ8Y5pv3S1SJ8STnNA
	 vN6DhsuF+jL93MlQVoZZM5j0VonPSGuhhlSo1GfdSWfb4NQ8LEcOnoXZpK2LAClcvN3X+
	 lsPOQXxz1pK4laEsj3M2GZd+7J1NCojQiZ5IfQsb4q0eJCXwJmA/SqIhYVx+0Nh3wg0z9
	 BQDiPQDwvMncMgi5cLy3kNLs8ohgO6z+XAy2cZ1hTTImvjgQHY2suVu9o0vRT3RYzauYP
	 2zj500yFYEBw3llCBge9cBsMOpAFgaZ9vuYVpnFl42gmnFqpG2IglN+AY9cv5RoW1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iFpdvZrbGXdcBm63lgsqyeLpbRg8A4DEB4u6RRmpYj8=;
	b=BXgXT76wLZmfGpulBZpQkE6L84lUsZZiQSB6T1XXrwARWR3NxAmJwmZ464y1eFQ+WnbO
	 xo1cj/j9kb0MpqN5XtgVz/zsiwDodsHUt/2Qkh9eXlWvnPbwsQeFHk1zp4/dlO5PE/YXd
	 mWR1kp5bbRExFpNpDlO5eTAtoNpdN66bSMzaY+9ZRXFEHcUbyAbDluL7xTpCK8wjLsjkO
	 YLuyveXpcqAZchF/ir+qjusLpTDoNKce55qZ5kOO41hj+9nKOS9se4etM/sibsOsGwjA3
	 LQe4+TBBVyvF9XJgJW0giBqRtYSfzPZp8+uDxkuERvDlxZ6mPOqXg19MKvbQgTDIZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/16h7vi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FA6606A334
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/16h7vi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C32D1F0092B;
	Thu, 10 Dec 2026 09:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894075;
	bh=iFpdvZrbGXdcBm63lgsqyeLpbRg8A4DEB4u6RRmpYj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d/16h7vinMWfj+3JVm0Y7uX2CcHwj6E9ZJoKjCgT6On69jf9wbd1hyRnnVRrl1KSF
	 mfIq/Df28IksuSpNB6h4x/GGyR+zpZIMnPhr+zUA4lR0RvSlAnoZVbN7GFknPwW4NX
	 CKuetpZPO8iIMoN+zjKIhleFywUoelG8SdrPV+cMn6THUyDAjgkfydO1z26Tgjy2QF
	 tWERwDBuU8jexFZmQWvZuHsYjqBVYMZ/5tj7Qdw0uuOPlxywpwy29BLZQo+Cbv1ELI
	 so8XqrKUQnJkX1DxiguhswBB3PPNppYAMKFUX3ko4F5hvd8pUWiC3aIGDuhTdskHO3
	 rSsGppfw2Ca2Q==
Message-ID: <sashiko-outbox-260643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/md-llbitmap: clear CleanUnwritten before skipping
 recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-2-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-2-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:14:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md: llbitmap_skip_sync_blocks() clears CleanUnwritten without
  flushing to disk
- [High] md: llbitmap_skip_sync_blocks() sets MD_RECOVERY_SYNC on
  RAID-1/10 replacement
--

commit d7e53ad81dcfad9471a8c2c11ca17a1c1f7b8631
Author: Yu Kuai <yukuai@fygo.io>

md/md-llbitmap: clear CleanUnwritten before skipping recovery

This commit moves the BitmapActionClearUnwritten transition from
llbitmap_start_sync() to llbitmap_skip_sync_blocks() at offset 0 so
non-lazy recovery clears BitCleanUnwritten before skipping ranges.

> diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
> index 1c9fcc746ec69..212f266d4f60e 100644
> --- a/drivers/md/md-llbitmap.c
> +++ b/drivers/md/md-llbitmap.c
> @@ -1752,6 +1752,11 @@ static sector_t llbitmap_skip_sync_blocks(struct m=
ddev *mddev, sector_t offset)
>  	int blocks =3D llbitmap->chunksize - (offset & (llbitmap->chunksize - 1=
));
>  	enum llbitmap_state c;
> =20
> +	if (offset =3D=3D 0 && test_bit(MD_RECOVERY_RECOVER, &mddev->recovery) =
&&
> +	    !test_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery))
> +		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
> +				       BitmapActionClearUnwritten);
> +
>  	if (p >=3D llbitmap->chunks)
>  		return 0;
>  	c =3D llbitmap_read(llbitmap, p);

[Severity: High]
Does clearing BitCleanUnwritten here leave the updated bitmap pages
unflushed on disk when the entire array is skipped?

llbitmap_write() only marks pages dirty for BitDirty, BitNeedSync, and
BitNeedSyncUnwritten, so writing BitUnwritten only updates memory.  Once
every chunk becomes BitUnwritten, llbitmap_skip_sync_blocks() skips the
whole array in md_do_sync(), bypassing llbitmap_cond_end_sync().

At completion, llbitmap_close_sync() does not flush bitmap pages, and
md_reap_sync_thread() -> md_update_sb() -> llbitmap_write_sb() only
writes page 0 while updating sb->events and marking the replacement disk
In_sync.

After a crash or power loss and reassembly, pages beyond page 0 reload
stale BitCleanUnwritten bits.  RAID-4/5/6 then treats uninitialized
parity on the replacement disk as valid, causing silent data corruption
on later writes.

[Severity: High]
Can calling BitmapActionClearUnwritten unconditionally set
MD_RECOVERY_SYNC during RAID-1 or RAID-10 disk replacement?

llbitmap_state_machine() scans every chunk and sets need_resync when
mddev->degraded is 0 and any chunk is BitNeedSync.  For non-RAID-456
arrays, it then sets MD_RECOVERY_SYNC in mddev->recovery.

On a healthy RAID-1 or RAID-10 array undergoing online disk replacement,
mddev->degraded is 0.  Once MD_RECOVERY_SYNC is set,
llbitmap_skip_sync_blocks() immediately skips all BitClean and BitDirty
chunks instead of copying them to the replacement disk.

md_reap_sync_thread() then promotes the incomplete replacement disk to
In_sync and drops the original disk, causing silent data loss.  Should
this transition be guarded by raid_is_456(mddev)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-2-yukuai@kernel.org?part=3D1
