Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798218;
	b=VXcA1Hl2MpSzUduPBJHiSJpYN3uyChZjaMu4gBC2K4iLhUvAf65VxUauhdRTD8yZdqQ9
	 I0OU4sPHLbW3Io2yyIygRC5oUnEG1VCmNGTJO/xoERiuA6cSG4eOoNCCfuxuebOOxBZJU
	 wqwsy0Qk1+1glCj9oU7CH8vc5WeUkBQdzb3LFiPSXfRMSIJl2Kcl93s/M8abKIQbz6DHW
	 Qnho3JfiSnHd/+YXA+KyCeH6T7QftiMloIKpL6NFqjDL0j3pzsaAM57tC2+/cujENaM9x
	 lDg+LRRxg2EPhtR7ntWyDwWNXF1tNHE+n7oGK9CwIp+xTdBy2k2ll8LJThcHAd4eKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O3gWdMasMjkD1q9wOBBdJsPa/XTKdKDMJO5gvR+6f2k=;
	b=Mi1XyvOVEZrlgEjQrRWYsPRuCR2jmOZcVQW2cLzv4HTcVBqSIOj8cpPNtgVK1f1/BVy/
	 A0VaiQognUP6dpg7r4+8Yj6/6GsnZI+fZqglMcg93q/jHOqj1pAueFqoMiLI50M2xqGEf
	 SM7hMlp4mHjZo2izlJwLtjg+Uu7AmWfF0XM/O+gjyL+G0zyeV0+kzD6dFSv1xeRVjkHZE
	 Nm/YMi7e340efrF91of9UeBRQTNjjLRwAlSkogJR84V81Is/SUYb3YPVyRzwsmXIImn+x
	 KagDeugjNXZ9V1eopUZdNKe3EFnO8Qyvh/3gbdSpxCXwAEct1YzXVcU5T/m/z3+IYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JXkjNC/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F42606A31D;
	Wed,  9 Dec 2026 06:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXkjNC/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FB51F0092B;
	Wed,  9 Dec 2026 06:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798218;
	bh=O3gWdMasMjkD1q9wOBBdJsPa/XTKdKDMJO5gvR+6f2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JXkjNC/ngyXMhQJQSyAQagA2GnjWOrDChO9PwSg/wpNsHlhlbVsFYFRiw1mx/MPGu
	 6u0Wjv3v4FJpbkVe48eIYGxDiqS+1hyNZS6iFhCySsln20WRd6jZ2J24nmRoKcySle
	 o9dfM8QUGhqgE+krIGOlQz/uPTfJ5MJ1KCRsOtieM4foC1wvcsPvPzMDh1vsHjwPDN
	 nlcpFUm36NFILFaiDhtEQVLSm3rMq19NILy57WcqwxFZL2s0Zo6Kj34Z8DZhCITpFg
	 tNJeEFyNdx5H1ivF7ZTyghyVnIK4Q1tTyqhlJ0SXg1Zewwj6btwMh2eN2rNgtuhhUu
	 pgz0b2QRO5/+A==
Date: Tue, 8 Dec 2026 22:36:55 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-raid@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	Anatolij Gustschin <agust@denx.de>,
	Saeed Bishara <saeed@marvell.com>,
	Rameshwar Prasad Sahu <rsahu@apm.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Anup Patel <anup.patel@broadcom.com>, imx@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v2 0/4] async_tx/md: Remove async_tx framework
Message-ID: <20261209063655.GH2380@sol>
References: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>

Hi Frank,

On Tue, Dec 08, 2026 at 03:40:49PM -0500, Frank.Li@oss.nxp.com wrote:
> This RFC is collecting more feedbacks to device when is good time to remove
> whole async_tx framework and how to remove it safely. And is overall
> direction correction.
> 
> Little to no real hardware acceleration usage:
>   Most systems run RAID5/6 parity calculations on the CPU using optimized
>   XOR/PQ implementations, while DMAEngine-backed async_tx acceleration is
>   rarely present or exercised.
> 
> Added abstraction and maintenance cost:
>   async_tx introduces an extra layer between MD RAID and parity operations,
>   making the code harder to understand, debug, and maintain.
> 
> Modern CPUs outperform DMA offload:
>   SIMD implementations (SSE/AVX/NEON and architecture-specific RAID
>   routines) often provide better performance than DMA descriptor setup and
>   completion handling overhead.
> 
> Obsolete hardware dependencies:
>   Many async_tx acceleration backends were designed for older DMA/XOR
>   engines that are no longer common in contemporary systems.
> 
> Complex asynchronous execution model:
>   Dependency chains, callback handling, and DMA transaction management
>   increase code complexity without corresponding performance benefits on
>   typical deployments.Simplifies RAID code paths: Removing async_tx allows
>   direct use of synchronous XOR/PQ helpers, reducing indirection in raid5.c
>   source code [linux/drivers/md/raid5.c].
> 
> Reduces testing burden:
>   Eliminates rarely used code paths that are difficult to validate and more
>   likely to accumulate latent bugs.
> 
> Aligns implementation with actual usage:
>   The vast majority of MD RAID deployments already rely on software parity
>   generation rather than DMA offload.
> 
> Current dmaengine support xor is
> 
> Driver File		Driver Name			First Added Date
> ==========================================================================
> mv_xor.c		Marvell XOR Engine (mv_xor)	2008-07-08
> ppc4xx/adma.c		ppc440spe ADMA (PPC4xx)		2009-12-11
> fsl_raid.c		Freescale RAID Engine (fsl_re)	2015-03-03
> xgene-dma.c		APM X-Gene DMA			2015-03-18
> ioat/init.c		Intel IOAT DMA (ioatdma)	2015-08-11
> mv_xor_v2.c		Marvell XOR Engine v2		2016-06-16
> bcm-sba-raid.c		BCM SBA RAID (Broadcom)		2017-05-15

This looks great from a design / architecture perspective.

The actual patches could use some work, at least to fix the Sashiko
comments (it found quite a few issues).

There is also debris that should be cleaned up as part of these patches:

- drivers/dma/ppc4xx/adma.c:20: #include <linux/async_tx.h> (build
  break), plus the now-unused ppc440spe_async_tx_find_best_channel()
  (drivers/dma/ppc4xx/adma.c:1368-1414).

- arch/powerpc/include/asm/async_tx.h: Entire file (only included by
  include/linux/async_tx.h).

- lib/Kconfig.debug:2481-2492: config ASYNC_RAID6_TEST (references
  deleted ASYNC_RAID6_RECOV, ASYNC_MEMCPY, and
  crypto/async_tx/raid6test.c).

- drivers/dma/Kconfig:145-146: select ASYNC_TX_DISABLE_XOR_VAL_DMA and
  select ASYNC_TX_DISABLE_PQ_VAL_DMA in BCM_SBA_RAID (both symbols were
  deleted).

- MAINTAINERS:4296-4302: ASYNCHRONOUS TRANSFERS/TRANSFORMS (IOAT) API
  entry pointing to the deleted files.

- Documentation/driver-api/dmaengine/client.rst:7-8 and
  Documentation/driver-api/dmaengine/provider.rst:98: Broken references
  to deleted Documentation/crypto/async-tx-api.rst.

- arch/m68k/configs/*_defconfig (12 files) and
  arch/powerpc/configs/ppc64_defconfig: CONFIG_ASYNC_RAID6_TEST=m.

- Stale comments in drivers/md/ referencing async_gen_syndrome,
  ASYNC_TX_XOR_DROP_DST, ASYNC_TX_XOR_ZERO_DST, async_tx.

Those fall within the scope of these patches, IMO.

Follow-up patches should remove:

- The dead async_tx plumbing in dmaengine

- The leftover async scaffolding in drivers/md/raid5.c

- Likely CONFIG_XGENE_DMA, CONFIG_AMCC_PPC440SPE_ADMA,
  CONFIG_BCM_SBA_RAID, CONFIG_FSL_RAID, CONFIG_MV_XOR, CONFIG_MV_XOR_V2,
  as well as parts of CONFIG_INTEL_IOATDMA.
