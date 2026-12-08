Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763470;
	b=F5R06Op34j7UImFQ41cJmvj7ezSrEzZc6R//DSlY0v5QK35Bq0thnzebW6+cNXjqf7VD
	 Sl2bGml2Xf/HqrQn3WvucqvVVZd0LVaPeuRDOiphsPFfg5dL0nCI2GVRSfAtgBE/a+mJe
	 DzsNWvYZWu/27ZsCFxguXmMh68lGyp5tcvuL4u7rXlguLeSsE4ilcbac3SN+UjCXFGL9/
	 U9H2/AVPaC2TIpjZYXdzR/+zFEb5MfKx4saAUI7rZA9eJ41mh1R7ote100jD5ekJy+aBn
	 WZmKltWlxEzvlyjAYnNJ0Wbk3SkKFpgs6yLUHIwiGLSEs7jyCUfT7n/xxKyFeqkzG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3/g74grjGZNQHQDKIQMg+X3X5kiZ52yG9y3cV9RvhgI=;
	b=gw6zb/1MMloDZuMiBUGcV8mJkyTbr1kfCv0LgSUgurBC0p3A+iqDY7Y+nDcF59Qm44+c
	 2dmcZZkUnYP+/Z2535WPShkwBmj4ZRLTY05l7OO0YHKNyVhjNn/6unAYDaV0NUBBKgG16
	 SCH0lo8mCUn9GI8I8JtNj4hVjWwMTVnzLS9vG2K2W1YW/BUdjgaDjnYe07T5aqK9dX5vw
	 Xu19PzbWau9q0U38ZiOJgILgqTGbyM1jTr4lsAhHmKB25mXMah5B0bBi2igU8GE8xh8/9
	 xD2MeuEBwsPWYIDrRxeaz639M2lrjM8RS9K5ZZrgTRndZMVwjXYAjPRbpeXxXgLxsWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHW1UPY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E739B606A31D;
	Tue,  8 Dec 2026 20:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHW1UPY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68CEF1F0092B;
	Tue,  8 Dec 2026 20:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763469;
	bh=3/g74grjGZNQHQDKIQMg+X3X5kiZ52yG9y3cV9RvhgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PHW1UPY6sD8Tyal6yFU3m3dvDX+eZJO9axX2c5I+atDnyLWqsNvmVkiKViwx9qf0r
	 Gf4a6Y4CC8QqFmP9lQK9st5ykGz4Ipy8aADkTyFOa8Um/CfhRxFbvyqURl1X6s27M9
	 T/wBB4Vw0FalaLA8N7ABsYgqxB05YCpR8yNXixaEKVtxgxhSQsa+7+PRygob+RCEUp
	 VYrHx2OFT5QqOPVJO2LlJaq4xQ65623dK/mALAX0KDKXg3n8RYSETx52H87a9xNaMb
	 3/M703Pqz1URA4XGWxvlYGn64wj6aRtK/TWCDuKjC+X6G3wNTHxehXzfEljJSgLpXo
	 tIIJVnwEQVynQ==
Message-ID: <sashiko-outbox-257457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] md/dm-integrity: replace async_tx with
 synchronous xor for journal
Reply-To: sashiko-reviews@lists.linux.dev
To: Frank.Li@oss.nxp.com, "Alasdair Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, "Song
 Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, "Xiao
 Ni" <xiao@kernel.org>, "Dan Williams" <djbw@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: dm-devel@lists.linux.dev, linux-raid@vger.kernel.org, linux-crypto@vger.kernel.org, "Anatolij
 Gustschin" <agust@denx.de>, "Saeed Bishara" <saeed@marvell.com>, "Rameshwar
 Prasad Sahu" <rsahu@apm.com>, "Thomas Petazzoni" <thomas.petazzoni@free-electrons.com>, "Anup
 Patel" <anup.patel@broadcom.com>, imx@lists.linux.dev, "Frank Li" <Frank.Li@nxp.com>, Frank.Li@kernel.org
In-Reply-To: <20261208-asycn_tx_remove-v2-1-5378f7c78431@nxp.com>
References: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
 <20261208-asycn_tx_remove-v2-1-5378f7c78431@nxp.com>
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
Date: Tue, 08 Dec 2026 20:57:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm-integrity: xor_journal() drops SIMD xor_gen() for scalar
  __crypto_xor()
--

commit 2a1d08721d42f96e6cad28d196551f1223e23569
Author: Frank Li <Frank.Li@nxp.com>

md/dm-integrity: replace async_tx with synchronous xor for journal

This commit replaces async_xor() in xor_journal() with per-page
crypto_xor_cpy() calls and drops the ASYNC_XOR dependency from
CONFIG_DM_INTEGRITY.

> diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
> index b83bddea03661..480987407d925 100644
> --- a/drivers/md/dm-integrity.c
> +++ b/drivers/md/dm-integrity.c
[ ... ]
> @@ -935,11 +930,16 @@ static void xor_journal(struct dm_integrity_c *ic, =
bool encrypt, unsigned int se
>  		}
> =20
>  		this_step =3D min(n_bytes, (size_t)PAGE_SIZE - pl_offset);
> -		dst_page =3D target_pl[pl_index].page;
> -		src_pages[0] =3D source_pl[pl_index].page;
> -		src_pages[1] =3D ic->journal_xor[pl_index].page;
> =20
> -		async_xor(dst_page, src_pages, pl_offset, 2, this_step, &submit);
> +		/* The journal pages are allocated in lowmem, no kmap needed. */
> +		src0 =3D lowmem_page_address(source_pl[pl_index].page);
> +		src1 =3D lowmem_page_address(ic->journal_xor[pl_index].page);
> +		dst  =3D lowmem_page_address(target_pl[pl_index].page);
> +
> +		crypto_xor_cpy(dst + pl_offset, src0 + pl_offset,
> +			       src1 + pl_offset, this_step);
> +
> +		complete_journal_op(comp);

[Severity: Medium]
As reported by Eric Biggers on RFC [1], does switching to
crypto_xor_cpy() regress journal XOR throughput by dropping SIMD
acceleration?

Previously, async_xor()'s synchronous fallback in do_sync_xor_offs()
passed these pages directly to xor_gen(), using architecture-optimized
SIMD routines.  With a runtime this_step, crypto_xor_cpy() always falls
back to scalar __crypto_xor() on every journal page in write_journal().

The commit message also states crypto_xor_cpy() is needed for arbitrary
alignment and length, which is inaccurate: page_list_location() and
n_bytes keep both pl_offset and this_step as multiples of 512 bytes on
page-aligned buffers, satisfying xor_gen()'s requirements.

Consider retaining xor_gen() (with memcpy() or memset() to initialize
dst), or updating the commit message to reflect the trade-off if scalar
crypto_xor_cpy() is preferred to avoid XOR_BLOCKS and FPU transitions.

[1] https://lore.kernel.org/r/20261022214457.GB1383716@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-asycn_tx_r=
emove-v2-0-5378f7c78431@nxp.com?part=3D1
