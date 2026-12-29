Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545173;
	b=Q9mIfPk0HIa5JGHEK05Cb+cL8edaRKZKwkV2uAb1Wz7tnqIYkUisXzDeAicvFqzSKbGn
	 ndWH7w16VkCQgmwBKw0wA56MGLYMSsIjkxjuhY7u4z56cZhXecJt5oUrvUKnL4efGqVOe
	 nslujIlKVrE0bsDe18EGI5wCUDdOUvKkzn1oS1zSdo8R2UxuNjSLlflry2sod5KDp8vgQ
	 6YmhRJY0n6Idn2ao56kAD0FVVdpYUOlHc7q2pcRSpovm7TPrI1hl4v5niyzPxEFYmXivo
	 TRzBLHxFcNBq8+juPOruNBv1z7s4umCvOqBM9cPmqlUTswVjtbMetfkvL7+vcr/9ntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JKRTy8DLGsy5/HmDKHevGYiusQFmV5jqVVzydh0BzVQ=;
	b=TAKDInDJvTedDbuyxYz1UOAb8qBflrok4aWMJujcaGx6k1sMWlhN6cO5msbu7+BVzoEa
	 rB/VlzVwPXduP52HAM/nBt9IP78hnP+Eqy273FeLafB0DG1HgpVhwgnxcAC/Ssl75vNLt
	 Ws8eKWUKHVphkz3mjewtvW608xR1LcwfNcvO7IKSFawRI3n7cK/3MmFOhDuYEm1UsRBaE
	 EVfV93t9/WTjXBFCX0F0LJ8kS8NscpsTXNfmBEofVq4XguuUmD/PyZu9IMLSD73GMb6SD
	 g+TstEEI6Gj60wwBLLT6JE/fxwa65hZcVl3mJ3b8Et6Q6xmkSUpapQfcZiS32hTp2Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNPVnLbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1339606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 11:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNPVnLbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2977D1F000D9;
	Tue, 29 Dec 2026 11:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545173;
	bh=JKRTy8DLGsy5/HmDKHevGYiusQFmV5jqVVzydh0BzVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNPVnLbR7UPXYXiTm68chVMxViFnihC1v+wXJZHypc1VgE5c4UKwm619B1Fh8xFv0
	 khpUmjA1SF6gENBV3b6YfNYVHHD/8Xa2o/CZge0Tp+R00thuPJqETt/lk1/j9QxLe6
	 dM31qoeuAyPlfu+eBMg9qfX2eLHnElk2bwegz7YkFLqIIbE+lJbZlHfhRb2uZTA5x9
	 l+2/StDHJqa2md074nWI8cJCd9Xu9v2BfvkgLLce137axVvtZyN84KkruqbfZLblZF
	 NddrAYUV7f01Q4Htf+Gx/X+Q+2VEPEG2dhDwNTvIvGojlKIL5hwLm691b7y+hfS2ER
	 eoJQdKuZv24GQ==
Message-ID: <sashiko-outbox-291461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y 6.12.y 6.6.y 6.1.y] md/raid10: fix stale
 bi_offset in sync_request_write()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229-raid10-stable-1@snowrabbit.org>
References: <20261229-raid10-stable-0@snowrabbit.org>
 <20261229-raid10-stable-1@snowrabbit.org>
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
Date: Tue, 29 Dec 2026 11:52:52 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] md/raid10: resync reads unrecovered sectors in
  raid10_sync_request() [1]
--

commit ad7893c53b52c8ba23d5c4f418e43fa13af2e702
Author: Zhou Minqiang <zhouminqiang2@huawei.com>

md/raid10: fix stale bi_offset in sync_request_write()

This commit clears bi_iter.bi_bvec_done on the source bio fbio in
sync_request_write() before reusing it in bio_copy_data().

Link: https://patch.msgid.link/20261126080632.1598653-1-zhouminqiang2@huawe=
i.com

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 18b5695345999..51d8a3a960fd8 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -2334,6 +2334,7 @@ static void sync_request_write(struct mddev *mddev,=
 struct r10bio *r10_bio)
>  	fbio =3D r10_bio->devs[i].bio;
>  	fbio->bi_iter.bi_size =3D r10_bio->sectors << 9;
>  	fbio->bi_iter.bi_idx =3D 0;
> +	fbio->bi_iter.bi_bvec_done =3D 0;
>  	fpages =3D get_resync_pages(fbio)->pages;
> =20
>  	vcnt =3D (r10_bio->sectors + (PAGE_SIZE >> 9) - 1) >> (PAGE_SHIFT - 9);

[Severity: Critical]
This problem wasn't introduced by this patch, but during resync of a dirty
array with a recovering member, raid10_sync_request() reads unrecovered
sectors past rdev->recovery_offset [1], which can fail a FailFast
member in sync_request_write().

After a power loss mid-recovery on a dirty array, md_choose_sync_action()
runs resync ahead of recovery while the recovering non-In_sync member stays
in conf->mirrors[].  Because raid10_sync_request() only skips NULL or
Faulty members, it issues REQ_OP_READ (with MD_FAILFAST if set) to it.

When that read fails, sync_request_write() hits the FailFast branch and
calls md_error() -> raid10_error(), marking the member Faulty, aborting
resync, and leaving the array degraded even though resync was about to
overwrite those sectors.

Without FailFast, a read error on unrecovered sectors still wastes read
I/O and spuriously increments rdev->corrected_errors in __end_sync_read().

[1] https://sashiko.dev/#/bug/linux-6bb6be89-6b7c-4f26-8594-a7ba9fd6a30f

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-raid10-sta=
ble-1@snowrabbit.org?part=3D1
