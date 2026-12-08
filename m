Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763352;
	b=IkhRGyLSn1TrvJi6ixDO+D5a7XmdX8fJqg1qEQKJEzrQkwo55toxCfu4Z2hRsFjoRW4i
	 h5/7tcMH9ey3734x841zJxKu4jT0w7ItUoEQEpt78xbWZBNt3bmoEXX8ugil+mZvafAEe
	 D9TBrKtKXV5HBaA8lmhZ3N7B9tu6XlC/AsPMEGISrGgv/QN5cXWWcVxEwa43fDIpYzWJ+
	 hPCtpx6MdOMcpV1LNQ9Uxg2IAzdIyUpEMrNU7pSuvKz7TEnoM2eBh0C2oqluOcD9KKSHp
	 Kgu0H/kRAyY/woly9sDV/y6LCjBFdavB1H04da49Wq3SBCZaF68+G0a8b9A5HjElvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8MM2NK/IuNsUH6JeRvrMaOOsUudjshzUoVQxmYH1FmU=;
	b=I5kdmG0BV4e+jUfnqCC8KHXhMo0SDnJGzNuV6GO1eFDcVf4RCEglqP/rtGn1sKglNUCi
	 l1JuZXwC1/kn+kErkss96J/swCzrNpl0/m3iPHENHHG6ddpF9OANkNDqPgCf4l2VyYbNI
	 SgmFOL3r3320sGjmctZrPQcaT/Tg6HPWrzL/H0fbiCURLYP6ZMvjTb9aOc+WA1a4M0HX6
	 ySrdpfkQdCkprECAiZCSHCzcHciWL58GNYaPQt3DpirO4BTkwXlRHsb++qpkUupGqxKJl
	 UR0UaQ7DS2T4o+ZeHMtF2WTypsucxBU1gtYeHzovZQtgqQ0Ykcy09NW+B1UIc9z740A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcRrqudh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F53F606A6A9;
	Tue,  8 Dec 2026 20:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcRrqudh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 202CE1F00A07;
	Tue,  8 Dec 2026 20:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763352;
	bh=8MM2NK/IuNsUH6JeRvrMaOOsUudjshzUoVQxmYH1FmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lcRrqudh/dJU2psug5WQkqTgtFIt5ZRPdn4sTXoL/gqoV/e9k6//rmXAmMDgEA33m
	 zZ6WcWXd60NDn7xFi5KniJ1Z62PUR3PlFtlXcmxrfAyMXCm8nxe163qK9HgCtLNyUi
	 aWRCsqUtv49UnUhC377neP70G+wPei7ae0UlBVXQGQVklPxVz84X0V50CKc5pIajWE
	 EybpKzIjbfgb82sZZ37KNXRSQ7ThqAqqb5D9e/5qllk9m5o0OyOLgEP/NbS1y8DbTX
	 3v8LXhwITQZYUho8w0SYqp7VwyHGu4qtpXyCGwa00jXHc9haUwe218EiqH6Y1Wkud0
	 CXtrifrsFN4Cg==
Message-ID: <sashiko-outbox-257455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] md/raid5-ppl: replace async_tx with synchronous
 xor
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
In-Reply-To: <20261208-asycn_tx_remove-v2-2-5378f7c78431@nxp.com>
References: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
 <20261208-asycn_tx_remove-v2-2-5378f7c78431@nxp.com>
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
Date: Tue, 08 Dec 2026 20:55:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] md/raid5-ppl: uninitialized ppl_page XORed in
  ops_run_partial_parity()
- [Critical] md/raid5-ppl: ppl_xor() aliases dest as src in xor_gen(),
  discarding page1
- [Low] md/raid5-ppl: commit message contradicts diff on XOR API,
  memcpy, and header
--

commit 7c485317b0a489a2ebd2716df1d426739b3406c3
Author: Frank Li <Frank.Li@nxp.com>

md/raid5-ppl: replace async_tx with synchronous xor

This commit replaces async_tx calls in ops_run_partial_parity() and
ppl_xor() with synchronous copy_page() and xor_gen() calls.

> - count>1:  memcpy + xor_blocks() replaces async_xor
> - ppl_xor(): xor_blocks() replaces async_xor + async_tx_quiesce
>
> Drop #include <linux/async_tx.h> and add #include <linux/xor.h>.

[Severity: Low]
Does the commit message match the diff here?  The patch calls xor_gen()
rather than xor_blocks(), does not perform a memcpy in the count > 1
branch, and includes linux/raid/xor.h rather than linux/xor.h.

> diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
> index 0530632f9d2a1..9855a2d6e710e 100644
> --- a/drivers/md/raid5-ppl.c
> +++ b/drivers/md/raid5-ppl.c

[ ... ]

> @@ -186,20 +183,20 @@ ops_run_partial_parity(struct stripe_head *sh, stru=
ct raid5_percpu *percpu,
>  				srcs[count++] =3D dev->page;
>  		}
>  	} else {
> -		return tx;
> +		return;
>  	}
> =20
> -	init_async_submit(&submit, ASYNC_TX_FENCE|ASYNC_TX_XOR_ZERO_DST, tx,
> -			  NULL, sh, (void *) (srcs + sh->disks + 2));
> -
> -	if (count =3D=3D 1)
> -		tx =3D async_memcpy(sh->ppl_page, srcs[0], 0, 0, PAGE_SIZE,
> -				  &submit);
> -	else
> -		tx =3D async_xor(sh->ppl_page, srcs, 0, count, PAGE_SIZE,
> -			       &submit);
> +	if (count =3D=3D 1) {
> +		copy_page(page_address(sh->ppl_page), page_address(srcs[0]));
> +	} else {
> +		void *dest =3D page_address(sh->ppl_page);
> +		void **ptrs =3D (void **)srcs;
> +		int j;
> =20
> -	return tx;
> +		for (j =3D 0; j < count; j++)
> +			ptrs[j] =3D page_address(srcs[j]);
> +		xor_gen(dest, ptrs, count, PAGE_SIZE);
> +	}
>  }

[Severity: Critical]
Can xor_gen() here XOR stale or uninitialized sh->ppl_page contents into
the partial parity?

xor_gen() accumulates into dest rather than overwriting it, and previously
ASYNC_TX_XOR_ZERO_DST zeroed dest first.  alloc_stripe() allocates
sh->ppl_page unzeroed and reuses it across stripe writes, so on every
reconstruct-write with count > 1 this corrupts the on-disk PPL data.

Seeding dest with copy_page(dest, ptrs[0]) before xor_gen(dest, ptrs + 1,
count - 1, PAGE_SIZE) (or calling clear_page(dest) first), along with a
count =3D=3D 0 guard since xor_gen() requires a non-zero src_cnt, would avo=
id
this.

[ ... ]

> @@ -706,15 +703,10 @@ void ppl_stripe_write_finished(struct stripe_head *=
sh)
> =20
>  static void ppl_xor(int size, struct page *page1, struct page *page2)
>  {
> -	struct async_submit_ctl submit;
> -	struct dma_async_tx_descriptor *tx;
> -	struct page *xor_srcs[] =3D { page1, page2 };
> -
> -	init_async_submit(&submit, ASYNC_TX_ACK|ASYNC_TX_XOR_DROP_DST,
> -			  NULL, NULL, NULL, NULL);
> -	tx =3D async_xor(page1, xor_srcs, 0, 2, size, &submit);
> +	void *dest =3D page_address(page1);
> +	void *ptrs[2] =3D { dest, page_address(page2) };
> =20
> -	async_tx_quiesce(&tx);
> +	xor_gen(dest, ptrs, 2, size);
>  }

[Severity: Critical]
Will including dest in ptrs[] cancel out page1 instead of accumulating
into it?

Because xor_gen() implicitly XORs dest with every entry in ptrs[], passing
{ dest, page_address(page2) } computes dest ^=3D dest ^ page2 =3D page2 and
aliases the __restrict parameters of the XOR kernels.  Previously
ASYNC_TX_XOR_DROP_DST dropped page1 from the source list.

In ppl_recover_entry(), each call then overwrites the accumulated parity
in page1, corrupting parity on disk during PPL crash recovery.  Passing
only page_address(page2) with src_cnt =3D 1 computes page1 ^=3D page2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-asycn_tx_r=
emove-v2-0-5378f7c78431@nxp.com?part=3D2
