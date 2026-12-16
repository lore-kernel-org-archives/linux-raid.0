Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426819;
	b=1hCnJXGox6czdSCwMAOkBYvrX7RdRK6e7cl5nYE0dHhWSjv9p5O5MolckZSG/GFp89dx
	 drMU9CTPqsH4/7jWbIT+KSKx6NboL24Ww56dXmU06Pv61VWkci6FU//6I0hhYRJ8Kiate
	 JsDer1K4PEvT0ycha7CDK9dcDjoyZsSwLpt1H5ZwYObHPsZqb0Efev2qgO6k5X6Sat0np
	 knRf9mi07UnlOrRV6b4KQPwKm8GpaLvY7f8sTW4blFwIi98yu/66Fspe5mWzN4dWNAahK
	 eTg7/vGQ025DPJdmLDGRSLSVkNfLjd1oBot7Vd1Yyur8k8fbQvWsRP81h9JoFDA64CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426819;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LqSm/cb1EKc9rD8+Nrsjp16Ho5RPSRLzMvKw1X+7Xm4=;
	b=NM0tYU/QVFM7ZVywGZ2ScxmAELnlnX6UykGvQuV4njv6HAX6OxpEL77mpPmTjdBjU5bL
	 Rrxd5QZ0tsciP66QTQF9pDNXPBUeHWqakFx0J4ouqo4geMZ0fP95VnKHiw49q1F25AF1l
	 G6PAKwVwX9gwZMEaQH/LTVygdBZYJvsjCPFbtHxWqXrj4mo81H+85g30l5DUqCrL6mE19
	 /E/4a2sNORp6k5FRjuabhj+kUq5guYYhTkqdd3cho+FC2+YPmHKsKz6YhSXoNTghpUhDJ
	 IeKq7PHOlITBM48lFXnd5DuEanN+opILmwDE278FzAxkllKX9W24VK87dtb4dmqq0Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86A2606A68B;
	Wed, 16 Dec 2026 13:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86A2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6184B68D32; Wed, 16 Dec 2026 14:13:32 +0100 (CET)
Date: Wed, 16 Dec 2026 14:13:31 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jack Wang <jinpu.wang@ionos.com>
Cc: Yu Kuai <yukuai@fygo.io>, Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Li Nan <linan122@huawei.com>, Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue
 limits updates
Message-ID: <20261216131331.GB3279@lst.de>
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com>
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
In-Reply-To: <20261216104908.609655-2-jinpu.wang@ionos.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 11:49:07AM +0100, Jack Wang wrote:
> From: Jack Wang <jinpu.wang@cloud.ionos.com>
> 
> queue_attr_store() freezes the queue under q->limits_lock. For md this can
> deadlock: a bio parked while the array is suspended still holds a
> q_usage_counter reference, so the freeze waits for it, while the suspender
> waits for reconfig_mutex held by md_start_sync(), which waits for
> q->limits_lock.
> 
> Add optional ->suspend() and ->resume() block_device_operations. When
> present, queue_attr_store() and the integrity flag_store() suspend the disk
> before taking q->limits_lock and commit the limits without freezing the
> queue. Other disks behave as before.

I don't think adding new methods here is an all that good idea.
We really should look into making queue freezing work for real for
bio based drivers - i.e. don't drop the freeze protection after the
call to ->submit_bio, but find a way to do it on I/O completion.

