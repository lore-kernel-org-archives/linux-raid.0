Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986985;
	b=PJajFkYCVL52e7VkD7Xy56AaIiK8es5jov7vOdPN09GiUk3KSgyepzOQBS8yUP0AXYPX
	 AjJ21zAAb7gS7niuj/GCEQIMEnRCxtg6Kvo57FGZNKFGtlHFHTckJYwCbF7RDq235vlWd
	 hq8oiGdTbGGD17wK40DX6RsSqsEVcuuQ9ZqhMCsqS8uJEHPS95aAPPh60vrYhAg8vldbV
	 E3ZbiQ3BvItWsAF9XR6xlAkigzGgk5wEDgYAVMrJ1+EJ5HcKlHdjKsa0TnXhhorGY8Zox
	 PYIwNGxE/YQ/O9PzH16mbFMYwxrFGfdjkIBDXLK9IIxVFhMaV4ZveMGxRtclQb4nhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=33nirOuTRXVtNA0EDQSaZbNX325Onb3gY7uilQ+hc18=;
	b=F0c880rd4zS44+HCHekPKa3vF4XC4FFUvywSoer2cbFz9/+3JcGUQ5ahpbCZoWrRLlp2
	 xQ3NeuatTWFANqTFHMf0niPoXoYBrssK0LWxYUu1KUfFnOPc+kNJQVTq7rISYlbvZ05+J
	 kE1ahDCyZ4GBfFJhM4oklf+MyGVXpgP5iAEDeXCiR6m1ZIa65Yz4U1krTF7Byqi7PWfq1
	 J0XdrvZq4gDQN3WfK6cxBt7TOc5f3JptKgsZS4Y/OUUKYpoMvqCpDJH1bl43wUgPMwkvj
	 It5SHCehNfIlkZoAvFZlG4yxh9wPAOmTMxu+WwpqLp4WiwytsypHOUo8X8Sam4jOaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUHUGtTi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A831C606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 11:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUHUGtTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD351F0092B;
	Fri, 11 Dec 2026 11:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986985;
	bh=33nirOuTRXVtNA0EDQSaZbNX325Onb3gY7uilQ+hc18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUHUGtTiCc7NVRITPio1cbIr97dQKYNNdGsWt9z+awu3f9+PI7v4YDt0nv3dzxOb3
	 nTKlQ/GGI0Kq+e6g9dW1hLCAX1kqfatq8qHfqzh7Xu/lIs8rS1wpa4jfRr6ZtvqjHg
	 85Wqsr2XfvfHt8zTsdub3eQ4AebdkkRXzGPUFngjsJyL3Bhan2w4Ex1X47OUHu+tYu
	 i7e6FzYsfhdNIwS1WC6SLsPw1QetM9vcHoXRiVi/T1DyvRPhUlDWNTUQTeeWvYD880
	 QwyAr/ZNbuPvp/qn20q9tKkmdn30yxHY78ZsXiAZfi0f+1deDgvnpL1m/uYuCm6VIB
	 vuLP3YalCH/ug==
Message-ID: <sashiko-outbox-263202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md/raid10: don't create an r10bio pool whose
 elements kmalloc can't serve
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuai Liu" <847807867@qq.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <tencent_AA82B40ACB9D3C78531DAEBE58F284B87B06@qq.com>
References: <7bf41cbb-7ed6-407a-abe6-f4ddfb994927@fygo.io>
 <tencent_AA82B40ACB9D3C78531DAEBE58F284B87B06@qq.com>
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
Date: Fri, 11 Dec 2026 11:03:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: kzalloc_objs() mirror allocs still warn on large
  raid_disks
--

commit 60c932ea97333031fbaf31629c0ba5c92c6a82b5
Author: Shuai Liu <847807867@qq.com>

md/raid10: don't create an r10bio pool whose elements kmalloc can't serve

This commit switches calc_r10bio_size() to return size_t and makes
create_r10bio_pool() return NULL when the element size exceeds
KMALLOC_MAX_SIZE, avoiding the warning in ___kmalloc_large_node() for
large raid_disks values.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 066c431544974..5a17d31b9737f 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -103,21 +103,24 @@ static inline struct r10bio *get_resync_r10bio(stru=
ct bio *bio)
>  	return get_resync_pages(bio)->raid_bio;
>  }
> =20
> -static inline int calc_r10bio_size(unsigned int raid_disks)
> +static inline size_t calc_r10bio_size(unsigned int raid_disks)
>  {
>  	return offsetof(struct r10bio, devs[raid_disks]);
>  }
> =20
>  static mempool_t *create_r10bio_pool(unsigned int raid_disks)
>  {
> -	int size =3D calc_r10bio_size(raid_disks);
> +	size_t size =3D calc_r10bio_size(raid_disks);
> +
> +	if (size > KMALLOC_MAX_SIZE)
> +		return NULL;
> =20
>  	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
>  }

[Severity: Medium]
Does checking KMALLOC_MAX_SIZE only in create_r10bio_pool() still leave
setup_conf() hitting the same warning on larger raid_disks?

setup_conf() allocates conf->mirrors via kzalloc_objs() with GFP_KERNEL
before calling create_r10bio_pool().  On 64-bit where struct raid10_info
is 24 bytes, raid_disks >=3D 0x2aaab exceeds KMALLOC_MAX_SIZE (4 MiB) and
hits WARN_ON_ONCE_GFP() in ___kmalloc_large_node() first.

The same happens during reshape on non-persistent arrays
(mddev->max_disks =3D=3D 0), where raid10_check_reshape() allocates
conf->mirrors_new via kzalloc_objs() before create_r10bio_pool() is
called.  Checking the limits before both mirror allocations would fix it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_AA82B40ACB9=
D3C78531DAEBE58F284B87B06@qq.com?part=3D1
