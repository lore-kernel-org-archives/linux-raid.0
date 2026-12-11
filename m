Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965277;
	b=BAJCVOFzczIU6dhs5mIoVR+zZ6pX2tiF/LJNQNfLxOCF8F9uAFuEST26L/e8+V/aEm+C
	 2BsF3SDMl4mdFQ1EOOpfWHD6KECiFPfSRaFOQkyjUzXCoWDbZi0xIab/9ge0fDOCPDaGi
	 2Oyo8Nod99VQPevT4Yb93LrXoSKC94SwbV9v3/OwVIcI8IPaLqQ8PY6j4penR8Zye/zL1
	 Kwc9IR18y+79RxKboZ7t6dUvfF9CWT0N0WRaO0sjEiwRmJqJnzPXQxXP5Ws60J2zhnXfD
	 yM2py8p/c3e3mlML2p0A5rEtiGvop5mgqli88NatsTVOL3PFUVWnCur9xRsKIH+WMyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965277;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:
	 X-Lms-Return-Path:References:From:Mime-Version:Message-Id:In-Reply-To:
	 X-Original-From:Reply-To:Subject:User-Agent:Cc:Content-Type:Received:
	 To:Date;
	bh=Bzy1uUR8L3Mx5kYsRJ1Ey68BWhk2wX3wFnZRMoWHUZc=;
	b=qR5t94g9hzUfcfMb+R+lP3h72b+SCp5/HVhIrixfySUBql/MkNDoyyegK1i8D1iTkcx4
	 pvoO8diL/hqJVARfFTEcW0/fT5cJgCFEHpTi/0tpcdnQTu9abHqwbzQB6wyIB6/LAqchT
	 +mKGZQrdIEH0W/7WQfc2q85uJzYdlZzX7WrgcsYZ4dJedu8KwcBezFEpi3T0l/S+OQAak
	 bJdgEujilKNLH0PP91YSH52NsdEqFCZa6FKpAKHgjhtL4nLMWwAh8esYe6j4vkJA/4Pxs
	 Gyr9heZMel91oXeKlHBHBQENw0AuDQ7wj0EsMVR5HZrV8O2UK3QUQHiKuexs6ttbQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=gCbnmpTb;
	arc=none smtp.remote-ip=209.127.231.47
Received: from va-2-47.ptr.blmpb.com (va-2-47.ptr.blmpb.com [209.127.231.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF30606A325
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 05:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=gCbnmpTb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796965271; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Bzy1uUR8L3Mx5kYsRJ1Ey68BWhk2wX3wFnZRMoWHUZc=;
 b=gCbnmpTbRuQC0k/NoNX1vIaddZCSHM+Y55Bmp3emgNGoI2MijgVxSbKeFYJnaYOBZKQTo4
 ccB4mRCiB6e0OQajNU4F865osquk3N7BJIOT9bexwgDp3CRkOUGhMZlLtBxehTcph1s9i0
 nO4ip1dx/nOKHf4LJKiZ92oxKpPZurFO9WsI+BlfLtwNzcr+skk35Qn2D2Di8cd8WfHpWY
 qRJTJOaN1JSS87DMcs3WrSwaZn7u+v8VELursUQawpIwOfcqZGWuF25ziRrhzvKmNuuRZs
 g72qNBVQld9YzhOpQ0gJQpVZ89/LJOtyHJM2sklLFtm95qszQFf/drouDJ/Gvw==
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b1b8396+ce7516+vger.kernel.org+yukuai@fygo.io>
References: <6b154105.7375a9b9.1d867b.1105.GAE@google.com> <tencent_BDECC9A73581E10E88354FB4BBA748E7B00A@qq.com>
From: "yu kuai" <yukuai@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-Id: <7bf41cbb-7ed6-407a-abe6-f4ddfb994927@fygo.io>
In-Reply-To: <tencent_BDECC9A73581E10E88354FB4BBA748E7B00A@qq.com>
X-Original-From: yu kuai <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Subject: Re: [PATCH] md/raid10: don't create an r10bio pool whose elements kmalloc can't serve
User-Agent: Mozilla Thunderbird
Cc: <song@kernel.org>, <magiclinan@didiglobal.com>, <xiao@kernel.org>, 
	<colyli@suse.de>, 
	<syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com>
Content-Type: text/plain; charset=UTF-8
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 05:01:09 +0000
To: "Shuai Liu" <847807867@qq.com>, <linux-raid@vger.kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Fri, 11 Dec 2026 13:01:06 +0800

Hi,

=E5=9C=A8 2026/12/9 8:49, Shuai Liu =E5=86=99=E9=81=93:
> SET_ARRAY_INFO accepts an unbounded raid_disks value and raid10_run()
> sizes each r10bio mempool element with it: 72 bytes of header plus
> 32 bytes per device.  With raid_disks =3D 0x20003 the element size is
> 0x4000a8, above KMALLOC_MAX_SIZE (4 MB), so the eager element
> allocation performed by mempool_create_kmalloc_pool() hits the
> WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE) in ___kmalloc_large_node()
> before the run fails with -ENOMEM as it otherwise would have.
>
> Mempool elements can only come from kmalloc (there is no vmalloc
> fallback), so make create_r10bio_pool() return NULL once the element
> size exceeds KMALLOC_MAX_SIZE and let setup_conf() and
> raid10_start_reshape() fail through their existing -ENOMEM paths.
> Computing the size in size_t instead of int also keeps the helper
> honest for raid_disks values whose real size no longer fits in an
> int.
>
> Verified on QEMU x86_64: with the reproducer the baseline kernel
> prints the warning on every run, with this patch RUN_ARRAY fails
> with -ENOMEM and no warning.
>
> Reported-by: syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0b6aa84041fda6dffa9d
> Fixes: c2968285925a ("md/raid10: extend r10bio devs to raid disks")
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
>   drivers/md/raid10.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 066c431544974..7603fd03247c3 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -110,7 +110,10 @@ static inline int calc_r10bio_size(unsigned int raid=
_disks)
>  =20
>   static mempool_t *create_r10bio_pool(unsigned int raid_disks)
>   {
> -	int size =3D calc_r10bio_size(raid_disks);
> +	size_t size =3D offsetof(struct r10bio, devs[raid_disks]);

Changes looks fine, but please update calc_r10bio_size() to return size_t.

> +
> +	if (size > KMALLOC_MAX_SIZE)
> +		return NULL;
>  =20
>   	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
>   }

--=20
Thanks,
Kuai
