Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981626;
	b=TtQDvim/ucsVnX4QDYkcx5HPEAptABdykowbAccrYERnXlfnRmlplZAz8VCd+fyyVM+2
	 CL5qR1BXzM4VS6mZEE5EJhkxJHO4SpHgbNJoXheOwM2//4Z1hwxX/2igdUqqklWpm+V+6
	 xtFWraslZEn9oXHPbF7YKcNqA1lkN2mP3UN9N4xwp8Pcx8jk0ozIEmJbkfpSnzfDCxlfE
	 QuG4kFpQnNSRJWawvFDEFaQTIB2EhQ/2sjI6Iiem23zYKeD4fkZ71EIrrpICQ3dbWTjnr
	 HEZBd6g3YvnntTsMigXCEzdYoFp2wZE/D2gA5tCLvcVlhR/9ZUbglZ2aPbgF9XBCu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981626;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:In-Reply-To:User-Agent:
	 Received:To:X-Lms-Return-Path:Content-Transfer-Encoding:
	 X-Original-From:Reply-To:Cc:Date:Mime-Version:References:Subject:
	 Content-Type;
	bh=Z1Bn+VofzXUDc5keLq+et5Fxu6UOXHE7sITwNbg6aRQ=;
	b=sB8wZLKqt2KjV4yW97HXUW18kaJbt68TcgtG690ekLQ/BIuCZyzR9o3oSTe71WuZ9yk7
	 uCMMkJUf2ZpsRE4rbcb1aVda7YWrBEufv1jf3nbz3j/9g1bu/DCGFFwMNw6mOS2ADOkcV
	 EPpacPW6lxTtXY+0rJXiOKnbtXwFLTXuJY2ca0VH4OuYiNcxNwcyeIwWeRDOkl/5Rtmkg
	 YyR2Se8SRwhr1u3l02IQ84hIYRs7cOwmrPi7efhyY5G9dK6AbSp7AinkjkuPl9Asj+L/g
	 0P5NizUCIBqa1/5sduUU/XxfOgw/A2Ys6mXS55mwTEquhvf/DpibfMK8FGpw4bAZWCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=SJJhLzW+;
	arc=none smtp.remote-ip=209.127.231.46
Received: from va-2-46.ptr.blmpb.com (va-2-46.ptr.blmpb.com [209.127.231.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90EE606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=SJJhLzW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796981621; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Z1Bn+VofzXUDc5keLq+et5Fxu6UOXHE7sITwNbg6aRQ=;
 b=SJJhLzW+KOV/brBoMRuYuFkJUWxAtWtLDtFQ6p+RFwyvhfIE+WJwc2ytWK2CG/kFc90hy1
 zQGuAfT4vW12+gGDgCXPeOlAYb8ym8uYlH/b7mDMzkbFFDvH01UahJE3UXsP5KszJnNS39
 xNn+dlNcxZR6RMUiDGHmBj8RlfMwwXd0EG96S+HzVk6TaGCW5C0/R14OEAmM4QIuM1wvXs
 AgV0nPyMlBMyW5S3IJxra8ERXOg3RO1aC/YMGTHz68TJwcWX0jVsIjpptbuSRfdCN2eH4t
 ziHi/pP4Ol7xbikRpMIjeuwbdKcyAEy//6DlHZcI9pqOGV7nrzfRL+osvQww1A==
From: "yu kuai" <yukuai@fygo.io>
Message-Id: <642a37ad-9084-422e-b3b8-727125bcdf45@fygo.io>
In-Reply-To: <20261118081421.2004-1-chenaibing@cmss.chinamobile.com>
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 09:33:39 +0000
To: "Aibing Chen" <chenaibing@cmss.chinamobile.com>, 
	"Song Liu" <song@kernel.org>, "yu kuai" <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b1bc374+baf753+vger.kernel.org+yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Original-From: yu kuai <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Date: Fri, 11 Dec 2026 17:33:35 +0800
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117235714.1101-1-chenaibing@cmss.chinamobile.com> <20261118081421.2004-1-chenaibing@cmss.chinamobile.com>
Subject: Re: [PATCH v2] md/raid1: reject oversized raid_disks values
Content-Type: text/plain; charset=UTF-8

=E5=9C=A8 2026/11/18 16:14, Aibing Chen =E5=86=99=E9=81=93:

> setup_conf(), raid1_reshape() and r1buf_pool_alloc() size the mirrors
> array, the r1bio pool and the resync buffer pool by raid_disks * 2.
> raid_disks is set from the user through the SET_ARRAY_INFO ioctl and is
> unbounded, so a large value makes one of those allocations exceed
> KMALLOC_MAX_SIZE: kmalloc emits a WARN_ON_ONCE_GFP() splat (syzbot:
> WARNING in r1buf_pool_alloc) and returns NULL.
>
> Cap raid_disks by the largest element size involved, and check the cap
> both in raid1_run(), before the pools are allocated, and in
> raid1_reshape(), which updates raid_disks on a running array through
> update_raid_disks().
>
> Reported-by:syzbot+c0e700c08ee88f60e54d@syzkaller.appspotmail.com
> Closes:https://syzkaller.appspot.com/bug?extid=3Dc0e700c08ee88f60e54d
> Signed-off-by: Aibing Chen<chenaibing@cmss.chinamobile.com>
> ---
> v2:
> - cap by max(sizeof(struct resync_pages), sizeof(struct raid1_info)) so
>    the mirrors array is covered on 64K page kernels as well.
> - add the same check to raid1_reshape(), which changes raid_disks on a
>    running array without going through raid1_run().
>
>   drivers/md/raid1.c | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
Applied

--=20
Thanks,
Kuai
