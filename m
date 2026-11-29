Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915581;
	b=UFFh4Xa5+gvkw1UVgJmJibqALfrp/0JALS2ejNZ+G8Z6xu3XZzzXCAtzyjpAq5w5jJu5
	 0KtdNRAgAF5Jy5vae8O5H0KUpsbKE5REKLlHCUSzwcgiRATJWy0KN7eZfJgpYQevcRwvj
	 q9xsnEHaa1nYzqB4O2Xrm7lBBr5BMQRHhKNObwnIuTlN9IK1HJxsQIix/juUgyJ8eYZbE
	 dth2Xr/D3OdXmhHZQd44dzbZrPPiUkLc3mdN0Ocz58x6/jIj8wwb3BoRP5EZQIh7L5LJN
	 FTyHnTZ802Pn1CfteFH8oud2FkOxsw1JsVHS6ShgYydBLkhdM7iibAJ4zmyw6Sx69Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915581;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Mime-Version:
	 Content-Type:Received:X-Lms-Return-Path:User-Agent:To:Date:Message-Id:
	 In-Reply-To:Reply-To:From:References:Cc:Subject:X-Original-From;
	bh=OhIqH1AW7wls32y7jeIaGEn6jR1BZNXxvHJSBewWCrY=;
	b=IgOIFmGCTvEBql+p9+ikbstCO+R5qgtdJgNHP4Eot6EXh3DhgH6/FwImGltrtAcdqzr6
	 /GAj6gHNBiPGtzQzq0B4FSRpYoGAUFVramB0RE6HcAhLe9atkte3TPGqLRwgNtT5g0SyJ
	 Opb8rl3lDBkO0o80aiQZABkug1r3z9S/8h4j60/YJbV9x10k4XnT+hxE/tz481p8xTOWu
	 3XFax6B2vR6Xi4pYOi5wy1hXbfvv9c0f2t9l8+pd3dLsD9kB+tlCuzKS3/gju6jo1Tnm4
	 UMcXlDQwgPQ27ID2iz7wwik6jx4agsfIpy42KKhYfM8a/V0hGnvAxjz0hqfbSHuz5Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=VPIOGUX0;
	arc=none smtp.remote-ip=209.127.231.55
Received: from va-2-55.ptr.blmpb.com (va-2-55.ptr.blmpb.com [209.127.231.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B00606A31C
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 01:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B00606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=VPIOGUX0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795915575;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=OhIqH1AW7wls32y7jeIaGEn6jR1BZNXxvHJSBewWCrY=;
 b=VPIOGUX0/BzmSf6cC3H+/RhRDQDCLh1ibb4y7mQ+YbDgk0J+CnGe0aNQqtCqq7yoyeW9E6
 2wlWWSd22M43zSl4EjgdRRhgMsFRHyBBr3XisVc3mYk83p+tYn1XYJSsvR+xw81iaxulAj
 wIfhKsHMKC20ANeFvhFv+taJ2kZ6JNMiVa/utFE420lBe7zbs97gwMQntuQonDbDdhaWGx
 3/Dr3FZoSHLVpG5jmoj/zigSfBaF+Iiro6OMiQsDskbgStV/25jxKww196JXYoP2zx1kj5
 aHZ8NFJWlj8JsIJ0sOGnZ/MLBZQNDbdkrgRYTNbtpMq3F2erqHDd7AJ59554+A==
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 01:26:14 +0000
X-Lms-Return-Path: <lba+26b0b7f36+25d4d5+vger.kernel.org+yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
To: "Zheng Shuhao" <viennaoffh@gmail.com>, <linux-raid@vger.kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Sun, 29 Nov 2026 09:26:09 +0800
Message-Id: <01fbe55d-3b14-4127-976d-f5300b8228ba@fygo.io>
In-Reply-To: <6afbdcc1.e6d8240f.129280.2aea@mx.google.com>
Reply-To: yukuai@fygo.io
From: "yu kuai" <yukuai@fygo.io>
References: <6afbdcc1.e6d8240f.129280.2aea@mx.google.com>
Cc: "Song Liu" <song@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, "NeilBrown" <neilb@suse.com>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] md: skip superblock validation for nonpersistent arrays
X-Original-From: yu kuai <yukuai@fygo.io>

=E5=9C=A8 2026/11/17 12:49, Zheng Shuhao =E5=86=99=E9=81=93:

> syzbot reported a KASAN slab-out-of-bounds read in
> super_90_validate() when adding a journal device to a nonpersistent
> 0.90-style RAID1 array.
>
> The reproducer creates a nonpersistent RAID1 array with 35 raid slots
> and then hot-adds a journal device. Nonpersistent arrays do not load an
> on-disk superblock for the new device, but add_bound_rdev() still calls
> validate_super() in the journal path.
>
> For 0.90 metadata, super_90_validate() indexes sb->disks using
> rdev->desc_nr. With 35 raid slots, this index can exceed the 27
> descriptors available in the 0.90 superblock, resulting in an
> out-of-bounds read even though there is no persistent superblock to
> validate.
>
> Skip validate_super() for nonpersistent arrays, while retaining
> hot_add_disk() for both persistent and nonpersistent arrays.
>
> Testing:
>
> - The original syzbot C reproducer triggered KASAN in the baseline
>    kernel in 4 of 5 clean runs.
> - The patched kernel completed the same reproducer successfully in 3 of
>    3 runs without KASAN, BUG, Oops, or kernel panic.
> - Both baseline and patched kernels were built with KASAN,
>    CONFIG_MD_RAID0, CONFIG_MD_RAID1, CONFIG_MD_RAID10,
>    CONFIG_MD_RAID456, CONFIG_MD_LINEAR, and DEBUG_LIST enabled.
> - mdadm tests 00raid1, 02r1add, 20raid5journal, and
>    24raid456deadlock passed with the patched kernel.
> - A baseline-versus-patched run of the remaining targeted mdadm tests
>    produced identical results: 4 passed, 10 failed, and 1 skipped on
>    each kernel. The common failures are in persistent 0.90 byte-order
>    handling and external DDF tests; no KASAN, Oops, BUG, or panic was
>    observed.
> - 24raid10deadlock passed with CONFIG_FAULT_INJECTION,
>    CONFIG_FAIL_MAKE_REQUEST, and CONFIG_FAULT_INJECTION_DEBUG_FS enabled.
>
> Reported-by:syzbot+c5969d7e0a934b384fd6@syzkaller.appspotmail.com
> Closes:https://syzkaller.appspot.com/bug?extid=3Dc5969d7e0a934b384fd6
> Fixes: 87d4d91616e4 ("MD: add journal with array suspended")
> Signed-off-by: Zheng Shuhao<viennaoffh@gmail.com>
>
> ---
>   drivers/md/md.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
Applied

--=20
Thanks,
Kuai
