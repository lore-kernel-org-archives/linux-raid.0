Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492448;
	b=qKdjNapgiP4sUHHQJr1+1nkZVMt/OOL1uR6KVkBknStX7ztf/ZOXOsnxljUcvROzrOxw
	 jNepYg5WkBGKcL3URodjeVnSd4ZfJZK5Byzf6ip6cVuiU1r7LfkreyMl8pinHF0jy/4ax
	 3AbH2O+hu4fvl2u/iCTJSWeKNo3NwvT8pB4YHiVdf74zg5zyKYOtNhiSYkW7HH/YNqFQF
	 EhAacyzXw4ApMC5tuSbGCPinB9u/URqmX1M6qpcTi65w7uiCdBXBzBiLyEcWBj80uTn2W
	 LVjlogMTYMcuPEJc3MvPtdTCI+2pNe7esVDs3spVF9GOj2bGUHdgYAV/np2f21M0iMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492448;
	h=DMARC-Filter:DKIM-Signature:Cc:From:X-Original-From:User-Agent:
	 Content-Transfer-Encoding:Reply-To:To:Date:References:Content-Type:
	 Mime-Version:In-Reply-To:Subject:Message-Id:Received:
	 X-Lms-Return-Path;
	bh=+K173PWx6BcGAm2K5vz4FBcfjGq7Tbj3wAIJXejgpyw=;
	b=ZHsNEV3otdniHC0iOt73CSTedn3AkQQ50RZ4whQSfovR9gnVKsQuiLdrnx+W4JyUnOI3
	 nK6rgjolzJsgqzckjspFD+ACqAa5rFah6T30gzKvuJMGJVseY76eYECKRuKezP1+xeL/b
	 9HTFTWGpMUwm9DwJjKKoYcADoGQ8jPKbR3XM9UOSX/tZavE4PJa7eOjK7mTWhQ/lANQSp
	 8irE6glrXTVkLURLNMTzHUFwOLF4BZbSjLnEXT6h9B6o8pwpKX/yRJcoFb82JXoPF38e/
	 YVI2/BLLjvRIFT/z70Nb4hsfy/CqlWXkrWVvWJs0ScNVVaHZH2Yc/wOLUbWdqhSx9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=OXT4Hohp;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760E5606A32C
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 07:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=OXT4Hohp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797492442; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=+K173PWx6BcGAm2K5vz4FBcfjGq7Tbj3wAIJXejgpyw=;
 b=OXT4HohpVZDi8bEviv12MIJaax0dfA+gbR0yF2/vqvKECIAaMCjgiD7Kmj/t+ub/dbFYGV
 G7UOI2xD3XzEjK8vajCjw0rQt6iYsUw/2/nCgdNG2UP+cgmqdYw6MqTytXzSMVSaQ1wbfs
 AaISFHbn9YIb0EGEwtcQR0Bx/8zyZ0v+pul7dKXJmvg1wLP/55Ga35e02PLxatxzIQAahH
 conR4XGnV/50UUm3tYVxYeyGycUSk91wlH7p6p3M295RwVBxAnC4GQ3nDTln2JSQTOCsUH
 JC9CkC1qpQ8qYiBEFNsvxIlDau7dsw2WFxg53S4PWj6L9GD/qPG72YDh/Deftw==
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Ni Xiao" <nixiao@fygo.io>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
From: "yu kuai" <yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
To: "Mykola Marzhan" <mykola@meshstor.io>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Thu, 17 Dec 2026 15:27:18 +0800
References: <20261213193139.515148-1-mykola@meshstor.io>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261213193139.515148-1-mykola@meshstor.io>
Subject: Re: [PATCH] md/md-bitmap: merge the bitmap copies of all members on load
Message-Id: <0e34eb48-efb0-46f4-8eb7-337e8ed72e3c@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Thu, 17 Dec 2026 07:27:21 +0000
X-Lms-Return-Path: <lba+26b238eda+f165f5+vger.kernel.org+yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/14 3:31, Mykola Marzhan =E5=86=99=E9=81=93:
> If a member fails and the system crashes or loses power before the
> superblocks record the failure, a raid1 or raid10 array with an
> internal bitmap can be assembled again with all members In_sync
> although their data differs.
>
> Each member has a copy of the bitmap, and read_sb_page() loads it from
> the first In_sync member. After a member fails, new writes wait until
> the superblocks record the failure, but a write that is already past
> that wait goes on. If its bitmap page is written after the member
> failed, its bit and its data reach only the other members. After the
> restart, if the bitmap is loaded from the failed member, the chunk is
> not resynced, and reads return old or new data depending on the member.
>
> OR the bits of all In_sync members that can be read, so a chunk is
> clean only if all of these copies say so. This can only add chunks to
> the resync. The resync then makes the members identical, with either
> the old or the new data, as after any unclean shutdown.
>
> Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
> ---
> When the superblocks of the other members were updated before the
> crash, assembly already handles the failed member:
> commit dc1cc22ed58f ("md: Whenassemble the array, consult the superblock =
of the freshest device")
> Here they were not updated, and only the bitmap copies of the other
> members show that the chunk was written.
>
> Reproduced on md-7.5 in VMs with two-member raid1 and raid10 on dm
> devices: one member is switched to the error target, a block is
> written, and both members are cut off. dm-delay holds back the
> superblock write of the other member to widen the window. Without the
> patch, when the failed member is the one the bitmap is loaded from
> (slot 0), the array comes back as [UU] and a check reports mismatch_cnt
> 128. With the patch, the chunk is resynced and mismatch_cnt is 0.
>
> raid4/5/6 share the load path but are not exposed to this sequence:
> they handle no stripe while a superblock update is pending.
>
> The patch and the tests were prepared with the help of an LLM. The
> reproducer script is available on request.
>
>   drivers/md/md-bitmap.c | 47 +++++++++++++++++++++++++++++++++++-------
>   1 file changed, 40 insertions(+), 7 deletions(-)

This looks like a corner case, because if a device become faulty, there sho=
uld
be a sb update to record that, so such device can't be re-add again. This p=
roblem
happens only in this strict order:

T1
device A set faulty
		T2
		new write start
		set bit dirty, A bypassed
		new wrtie done, A bypassed as well
update sb

There should already be a Blocked state that all writes will be blocked, I =
think
it can be set together with faulty, and be cleared after sb update.

>
> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4ba934de186c..76301a4a8a50 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -344,14 +344,34 @@ static void md_bitmap_checkfree(struct bitmap_count=
s *bitmap, unsigned long page
>  =20
>   /* IO operations when bitmap is stored near all superblocks */
>  =20
> -/* choose a good rdev and read the page from there */
> +/*
> + * Choose a good rdev and read the page from there.
> + *
> + * A bit is set on all rdevs before the data is written to any of them, =
and it
> + * is cleared only after the data has reached all of them, so any copy w=
ill do
> + * as long as all rdevs got every update.  An rdev that failed did not, =
and if
> + * the array stopped before the superblocks recorded that, nothing tells=
 this
> + * rdev from the others.  So with @merge a chunk is clean only if all go=
od
> + * rdevs say so: the bytes from @skip on are ORed from all of them.
> + */
>   static int read_sb_page(struct mddev *mddev, loff_t offset,
> -		struct page *page, unsigned long index, int size)
> +		struct page *page, unsigned long index, int size,
> +		bool merge, unsigned int skip)
>   {
> -
>   	sector_t sector =3D mddev->bitmap_info.offset + offset +
>   		index * (PAGE_SIZE / SECTOR_SIZE);
> +	unsigned int nbits =3D (round_up(size, sizeof(long)) - skip) *
> +		BITS_PER_BYTE;
> +	unsigned long *bits =3D page_address(page) + skip;
> +	struct page *tmp =3D NULL, *dst =3D page;
>   	struct md_rdev *rdev;
> +	int ret =3D -EIO;
> +
> +	if (merge) {
> +		tmp =3D alloc_page(GFP_KERNEL);
> +		if (!tmp)
> +			return -ENOMEM;
> +	}
>  =20
>   	rdev_for_each(rdev, mddev) {
>   		u32 iosize =3D roundup(size, bdev_logical_block_size(rdev->bdev));
> @@ -361,10 +381,20 @@ static int read_sb_page(struct mddev *mddev, loff_t=
 offset,
>   		    test_bit(Bitmap_sync, &rdev->flags))
>   			continue;
>  =20
> -		if (sync_page_io(rdev, sector, iosize, page, REQ_OP_READ, true))
> +		if (!sync_page_io(rdev, sector, iosize, dst, REQ_OP_READ, true))
> +			continue;
> +		if (!merge)
>   			return 0;
> +
> +		if (dst =3D=3D tmp)
> +			bitmap_or(bits, bits, page_address(tmp) + skip, nbits);
> +		dst =3D tmp;
> +		ret =3D 0;
>   	}
> -	return -EIO;
> +
> +	if (tmp)
> +		__free_page(tmp);
> +	return ret;
>   }
>  =20
>   static struct md_rdev *next_active_rdev(struct md_rdev *rdev, struct md=
dev *mddev)
> @@ -864,7 +894,7 @@ static int md_bitmap_read_sb(struct bitmap *bitmap)
>   				bitmap, bytes, sb_page);
>   	} else {
>   		err =3D read_sb_page(bitmap->mddev, offset, sb_page, 0,
> -				   sizeof(bitmap_super_t));
> +				   sizeof(bitmap_super_t), false, 0);
>   	}
>   	if (err)
>   		return err;
> @@ -1370,8 +1400,11 @@ static int md_bitmap_init_from_disk(struct bitmap =
*bitmap, sector_t start)
>   		if (file)
>   			ret =3D read_file_page(file, i, bitmap, count, page);
>   		else
> +			/* the bitmap superblock is not part of the bits */
>   			ret =3D read_sb_page(mddev, 0, page, i + node_offset,
> -					   count);
> +					   count, true,
> +					   i =3D=3D 0 && !mddev->bitmap_info.external ?
> +					   sizeof(bitmap_super_t) : 0);
>   		if (ret)
>   			goto err;
>   	}
>
> base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7

--=20
Thanks,
Kuai
