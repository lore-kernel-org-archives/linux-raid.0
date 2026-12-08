Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703092;
	b=t/eZXWI+5AoTVxWAVIbuRt3LN2/5PUC2BoxXDEfXVKkDbMLT6eGjHYfTvQ67wWXJr2pv
	 HghO+C5s6kNLeaKHijxsxPI/5jprlXUeHctakxYi5PtI5z123pQDteGCwMfC0HGvQuecP
	 KlIWeKLU6zC5TZObEBL85F6Y8M36wo25bxZF5OR1Wq/Sh/DJPwN1aSrqMwdH1b56hi41i
	 gOQH3I4n1W3ARJx3OMN8f4LelkapToO7kWkucE/Mx1lpcXI7LLSyoW0WKYTdqr6+ZS8VW
	 mO4wl9Oba5mzFtzFZeeZ88GsAqPxLhepe/zkJJyfI5EcIPM2WkT4QD338ktGtJQN/Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OkD+31PJ7SZ2tp74VGtGqn57RvVrfTI8UY4Rc+rTdVA=;
	b=5QIJJP3EYaN6tuKjLcTUyJpgU7tRh8geh1owzSGmWieLa1ct6mzfzfUXuCe7oK6vW9NU
	 g3zZYaRlPH6Dt/nfzp5oCfJ5MnNsJ1MAqhheNr1v8Ltvn/nsJRCTLEk++utyb+NWlZqTU
	 DvR2W//tUMrYy7sW3OJQ4SxEEM7rG7OUFoB+Utzetu0K1iSvnHV6SPBfv1aRvjg7FbP/2
	 Vx0eMfKciK3U8TPfV9QFwDy9FITBX/ZjTLd9w9UUiLEQeo70M9TEcKNiuXDrLNIw35AIs
	 R33TeFgetJAVCB53EXs1BXxLQSqp3RXmT8U+Fsf3SgiEp53WxWsIAl5cjGu+SG7G8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdDZh8wE;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F351C606A31D
	for <linux-raid@vger.kernel.org>; Tue,  8 Dec 2026 04:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F351C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdDZh8wE
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f045b921caso28336995ad.3
        for <linux-raid@vger.kernel.org>; Mon, 07 Dec 2026 20:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703091; x=1797307891; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OkD+31PJ7SZ2tp74VGtGqn57RvVrfTI8UY4Rc+rTdVA=;
        b=vdDZh8wE7M4KHh1AXOfOXeoSs3QMm1nmvBrWyNFOpIS7oh+/H2MXHGSJNAjFIIqSEa
         BbSIJ6KbPfBKAoP6YAxV5g2diTKFQL73+VFUEGEyJ5o1mUk3LjzBz8Pyiz01sf7CbThJ
         fWpojci/iiiNkk54q0FIvUBZi4FS55Dbo4evJfllg54qclApkzuwv/MduNjb2H4leVug
         EofmNhMn36re+CbVNibN+VvTJdUKoPAgFYnJhwuadHfmftoLlYlj2GJPnOt2p7HERgK7
         FIfyQT2tTBN1gyVfx3esqhI2ZsQTjiOtH6iEB/mizd2Hh8K4EF138vGAnwW1VM301CgF
         xYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703091; x=1797307891;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OkD+31PJ7SZ2tp74VGtGqn57RvVrfTI8UY4Rc+rTdVA=;
        b=p5MRUEsh4Km5lkhoPpXuXtlf4Ie6JQN5p/HdkrC3Ws/iweQTtTJcCZ2v96rGa4gwEe
         xssscFc+MqAgxyofa0K3Olrdzp2UasOgIK4Wq2JoeLAyXVceTVbdWVZRplunqDY5KCA4
         56Nn3tYo0JsmCQn2SUbWg1rwHeGnDuK8OYvlh0KuPNGhhPIrwgsq0necLE729L+BDJ/c
         zftrdYrdDMQe30IrgdrfsPnCIyuCbsKi/+p1NTasayIkqsnm7hGKtZpdQvYx842LG0aA
         CLtOXcP11Kl5w6rm82CIPKRh9gkih+Ln4hneyYNhti3lbANrZgRejbWvwZU9n3x08A6g
         dyvg==
X-Forwarded-Encrypted: i=1; AL+hErH7qI8uTuusWpx8A1Fy+KKkzarhyruvNmMcWVP2kmpkqko6odWGHaEw+IgwOaMKKX9H0+eSywguLfR3@vger.kernel.org
X-Gm-Message-State: AB4q+uGnNDgp7zP+c0gjvMEWNjVdnrl8dDhOtD9NAzaAXmaoXbR88mpz
	jDMRHEyXgjcbJL6R78zpKcppbbaqtGRMohdNL/yWQgqrOJW1M3Nf2VbwnyqER+ZV
X-Gm-Gg: AZFdTZeQUkA6z1L/5kG4W09ujHpZVWYd1fHuV9qJ2EaR17zVWEdCNcUrqPjxZw5PIub
	5YpO1CxYngDB2gQZsJirAhkUvIuK6R9AlGWttaRC/X+B+Q7QYWXy2fSCXumfFL3+R4yplkZSUCQ
	644v3ne/DnJoM5yZWbnFl/tjs/mHML6mQr95m2CK2QGEjVPKVkMT/IwW1YQ2RGgdpt/FpFDfrPi
	8goxzu5XMcoMJMkENoHBsXosOifs799uLYNGbvqS47W8znYfV7x9B/LwnXbmPajd80WYCWO896t
	mvUmnfKBWiFo0/eOtJeTZGtZtxYhYOWBcUbbqz0eV1I+DFNp4jkEzENY0HJmCQ2fdmadCFTc43U
	wqqvs9cSxLW+gv44ySzvxsAIFz9FK52cmPNyb2M3S3K2K9D6UHkkf53tEK/cHc/oybQ/N77UcEG
	mNnZ5v994bYTBgV8G680o1LpKOoXMy93Y1D678xMSxZk4O8R+jO1JO/lhzoLxjO6idG7llmTt7C
	ALB0BacyX6w9slQsgAsMjroxn3vqMbqXDEXM+cuzxHYjIaiCWpRbkNRZMfY9uuuK0juCtQ0/MYt
	6Qnuy4xial31t3CfG6z0zZ/4yYQNCmHC26Kd3hB5
X-Received: by 2002:a17:903:298b:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f1ba184575mr121776405ad.34.1796703091121;
        Mon, 07 Dec 2026 20:11:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7961aa5sm59172815ad.61.2026.12.07.20.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:11:30 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: yukuai@fygo.io
Cc: song@kernel.org, linux-raid@vger.kernel.org
Subject: Re: [PATCH] md: Clear MD_CLOSING when array_state_store() fails to
 take the lock
Date: Tue, 08 Dec 2026 04:11:27 +0000
Message-ID: <179670308749.1329169.16168270480211966823@gmail.com>
In-Reply-To: <179665754767.1181434.2769941940308082551@gmail.com>
References: <179665754767.1181434.2769941940308082551@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Kuai,

> Already fixed:
>
> [PATCH v4] md: don't leak MD_CLOSING when array_state write is
> interrupted - Jack Wang

Thanks, I missed that one. Please drop this patch.

Thanks,
Alex
