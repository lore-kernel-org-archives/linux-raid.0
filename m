Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427602;
	b=un70lw7xsXTv5W7VS6QU6h7sm4o/XJ9aI2meIn+eG/+264MeNKhFVrMxwBtCFYqejqV/
	 QQUuGMA+joN74UgYaxiUTHKGZAukElq8Gdb2pJhwFW8pLX1kXaKTkcc9mcc6lh9TExwRG
	 YB06iJSpZfpPy0VQVv+ML4ipxFIpOjZf0WmapBQQia7Wp/3zX94GdnCUG21vdIYl6rQV5
	 friEnc5P5QQy1WXYkwXG/BTpOg6Tk+aowR3+B2rlrr4VA7/MVlkNf4X5MTVBX7N0ts7vf
	 B6KHPkjI+LYUO5VjO5x7/ZJOm3VRi66OWxujB9ae+B/kTHvS7QlSMTSgti6a3t4QECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427602;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C8gjyGjng//EkP+vcdN3QeMGsNGF+wFipcai1l669jc=;
	b=UEiiEfeZ84yfpbeZj6+ntrq4e/5mcx+4aWbvf241ar3BqZH+f1BlBqnaY+6SWqcZ438D
	 OnFGo7OOD43z8vzuKLI80N5Bb3Q+TnZkt+fJfOqf9Mk/N4+MSUw4nmPBMkVVd1KIU2HjC
	 tc1vhr9ypDeTd3wGxhofG1f9Q4SONFEwZyDAvXzWd5UKA0PtomKNIHVQp8Ys4L061IP9S
	 zqxYM/HwKrAuF/800QB95wY1uNSfnErVM5XX9AJJ3s3Rov8TCZ96HX7BepdqV6utfRrC1
	 g5br65+XqE/jGdCcvsiu7YDmqpGjXP3zSnJAwnsXLcuC+kQdnIVKrJLX7kENd/ExqzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1AGe4MV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B93606A31D;
	Wed, 16 Dec 2026 13:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1AGe4MV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2E81F00936;
	Wed, 16 Dec 2026 13:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797427602;
	bh=C8gjyGjng//EkP+vcdN3QeMGsNGF+wFipcai1l669jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R1AGe4MVFPIj6hyXklqlGI45Ad6A9UICfeCakHkcBBN4GA8ATgsDvcM9R857mgTPe
	 nfEmw9R9kaFaXcg9RzHBzyBs32v+tkBkqVlo8pj6ENoDqDPpXoYpn8vHr8JBznZAZ0
	 fsi5FkRQZUXTJm8pLCG3vbFc752W7fklwTg5FJUA=
Date: Wed, 16 Dec 2026 14:26:06 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Yunye Zhao <yunye.zhao@linux.alibaba.com>
Cc: stable@vger.kernel.org, Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>, linux-raid@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>, joseph.qi@linux.alibaba.com
Subject: Re: [PATCH 6.18.y] md/raid5: clear bio status after waiting for
 reshape
Message-ID: <2026121648-silencer-designate-b948@gregkh>
References: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com>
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
In-Reply-To: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com>

On Wed, Dec 16, 2026 at 09:04:53PM +0800, Yunye Zhao wrote:
> The STRIPE_WAIT_RESHAPE path sets BLK_STS_RESOURCE on the md clone and
> md_end_clone_io() propagates it to the original bio. A successful retry
> never clears it (req_bio_endio() only writes bi_status on error), so the
> IO completes with -ENOMEM. Clear front_bio->bi_status after the reshape
> wait, as the non-split path of upstream commit 661102bb87e4 ("md/raid5:
> split reshape bios before bitmap accounting") does.
> 
> This is a stable-only patch taking just that status clearing. It applies
> on top of commit 418b3e64e445 ("md/raid5: Fix UAF on IO across the
> reshape position") queued for 6.18.y/6.12.y, which replaces
> md_free_cloned_bio() with the completion wait.

Why not take what is in upstream instead?  That's always preferred.

thanks,

greg k-h
