Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624536;
	b=mWvqEEnfJM0VA93U+xVFueVjFtA1SdmL4VIThKIg7EsV26U/0SJ9AcQFoFrIzd0nlgZ9
	 7JqQnLKy4YJdu3Xzrs692aeKjVfX4hjcupoLJaB3C3F7Oq0+pDhYRE+HkltXsJskg7Aw3
	 HcE5oc8h5fK0V0AgJ7viysTQUBt6PxHELJSXmMTlFBLjdxQ8cQ/+p5Aj5b7O9CPjhs9PO
	 x6zTAuEWhbNiIzKn7vxS6TVZn0yma4BM4VcqYgha9ULcGCfj8nwPzcOqSbY5E3NpQFifz
	 FKkZxGpCeOyhkLqggmZiNrRX38ljO812L21hI4xA/WL4/MxeqybqVj9ufALnOSwIg8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TTZnQnDRzXvgNX+bAitaiHh3nuyAfMbgcco98z/qUjA=;
	b=AhDSewePMt3GTNZe442jirvI1OjTxeUc+B5RZqsjc8PU4QZDQgPKGgodnwfb/ygpOAZy
	 JooXGWVKLsGrBrMvITlWOb2bhfauDPtatRgEsp4aBPZwBZBe2tbKMlwVJIL/J2RhTzQ8C
	 wCruPGl7x85X+Pi3TuiS83r89RZKhQzUhEj3zhjOCpmq3HR0a8WFdQwnQdrkrAC9kNvSY
	 1WEP0m0q1aJTY+yQsooV0bfRRYNgbgNSPbH384U1ItqWQtq08T97qEQNlbaTRf7eTnb+O
	 E5LvXBv84ju4lwa3rbFIt1Sc/MucCoTAGBMC7echu2XsK8cbcuuZK4wv7LIezSMBg7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chEt8YVk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C27606A31F
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 09:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chEt8YVk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166A21F000D9;
	Wed, 30 Dec 2026 09:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624536;
	bh=TTZnQnDRzXvgNX+bAitaiHh3nuyAfMbgcco98z/qUjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chEt8YVk1wDP1sbknOdWmBBCrdqgvo/tJN3tinYm/nPcm3oH9J5aMsjEPD295yLsv
	 75qiGtrtAoH9XXqR4pBIW+0KPjKKZvvUsPuDcKHA9sKE7cB3o1J3nMB6u5ngE/2MRy
	 J8EnESzfJbb5m788Qiyd4HZ4XFyAhkBy1SVfeM23gaycIkxuVK2qw7y55Yaar/xdUs
	 nA+wSDFJ696WkC8fCZtyOdisrnhzikIDnWbZzQ1Cpuqun2abkzMCZ/jGzRBbkEkbTR
	 yEDcwhukfuj684O5jZORpkesKmYV+p2f/1b1qMdBNMjAgIZo/+DiVSODEfeom2fQMZ
	 7VYYFdimlYjQg==
Message-ID: <sashiko-outbox-292649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: only compare against a reference rdev with a loaded
 superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuai Liu" <847807867@qq.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <tencent_5458DE44B97BB8B4010B983C79D3136EAB06@qq.com>
References: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
 <tencent_5458DE44B97BB8B4010B983C79D3136EAB06@qq.com>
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
Date: Wed, 30 Dec 2026 09:55:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] md: find_sb_loaded_rdev() can still return an rdev with
  uninit sb_page
- [Low] md: Fixes trailer subject omits [PATCH] prefix for commit
  6d7ff7380b2e
--

commit abbe9d895c836d4362ad580c4b69166d368287a4
Author: Shuai Liu <847807867@qq.com>

> md: only compare against a reference rdev with a loaded superblock
>
> new_dev_store() and md_add_new_disk() (in the !mddev->raid_disks path)
> pick the first entry of mddev->disks as the reference device for the
> load_super() comparison without checking that its superblock has been
> loaded.
>
> A device added with ADD_NEW_DISK on a not-yet-started 0.90 array is
> imported by md_import_device(dev, -1, 0), which skips superblock
> loading and leaves rdev->sb_page uninitialized (it is allocated with
> alloc_page(GFP_KERNEL)).  Since bind_rdev_to_array() prepends devices
> to mddev->disks, such a device ends up at the head of the list, and a
> subsequent write to md/new_dev makes super_90_load() read the
> uninitialized superblock of the reference device:
>
>   BUG: KMSAN: uninit-value in super_90_load
>    super_90_load+0x1c0c/0x2300
>    new_dev_store+0x967/0xd90
>   Uninit was created at:
>    md_import_device+0x2f8/0xf00
>    md_add_new_disk+0x882/0x26b0
>
> Fix by choosing the first rdev with sb_loaded set as the reference
> device, and skipping the load_super() comparison when no such device
> exists (which behaves the same as when the array is empty).
>
> Fixes: 6d7ff7380b2e ("md: support adding new devices to md arrays via sys=
fs")
> Reported-by: syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd79e961d58a0236e3d78
> Signed-off-by: Shuai Liu <847807867@qq.com>

[Severity: Low]
The Fixes trailer omits the "[PATCH]" prefix from the cited commit's
subject.  Should it be:

  Fixes: 6d7ff7380b2e ("[PATCH] md: support adding new devices to md arrays=
 via sysfs")

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 73fe58cf261b8..c4a33dbd194c0 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -1035,6 +1035,17 @@ static struct md_rdev *find_rdev(struct mddev *mdd=
ev, dev_t dev)
>  	return NULL;
>  }
> =20
> +static struct md_rdev *find_sb_loaded_rdev(struct mddev *mddev)
> +{
> +	struct md_rdev *rdev;
> +
> +	rdev_for_each(rdev, mddev)
> +		if (rdev->sb_loaded)
> +			return rdev;
> +
> +	return NULL;
> +}
> +

[Severity: Medium]
Can find_sb_loaded_rdev() still return an rdev with an uninitialized
rdev->sb_page when sync_sbs() sets rdev->sb_loaded =3D 2?

If a 0.90 array is configured via sysfs (leaving MD_SB_CHANGE_DEVS clear),
an in-sync disk and a spare are added with ADD_NEW_DISK (sb_loaded =3D=3D 0,
sb_events =3D=3D 0, uninitialized sb_page), and a first write bumps
mddev->events from 0 to 1, md_update_sb() calls sync_sbs(mddev, 1):

drivers/md/md.c:sync_sbs() {
	...
	rdev_for_each(rdev, mddev) {
		if (rdev->sb_events =3D=3D mddev->events ||
		    (nospares &&
		     rdev->raid_disk < 0 &&
		     rdev->sb_events+1 =3D=3D mddev->events)) {
			/* Don't update this superblock */
			rdev->sb_loaded =3D 2;
		} else {
			sync_super(mddev, rdev);
			rdev->sb_loaded =3D 1;
		}
	}
}

Because rdev->sb_events + 1 =3D=3D mddev->events holds for the spare,
sync_sbs() skips sync_super() and sets rdev->sb_loaded =3D 2 with
rdev->sb_page still uninitialized.  A later write to md/new_dev picks
that spare and passes it to super_90_load(), reading uninitialized memory.

Requiring rdev->sb_loaded !=3D 0 in sync_sbs() before taking the skip branch
would ensure an unloaded spare populates sb_page via sync_super().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_5458DE44B97=
BB8B4010B983C79D3136EAB06@qq.com?part=3D1
